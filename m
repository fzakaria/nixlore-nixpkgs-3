From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] elasticsearch: 7.17.27 -> 8.19.25
Date: Sat, 30 May 2026 12:43:26 +0000
Message-ID: <525946.patch.b41c7c573ba5@nixpkgs.nixlore.dev>
In-Reply-To: <525946@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946/commits/b41c7c573ba5bfd8caeb18b4e0d9a1cff21b26ad
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ingest-attachment`, `repository-s3` and `repository-gcs` plugins are part of Elasticsearch since 8.0.

Signed-off-by: cinereal <cinereal@riseup.net>
Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_017HyDVPqU9bvNVjMiv6yPnV
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 .../modules/services/search/elasticsearch.nix |  15 +-
 nixos/tests/elk.nix                           | 266 +++++++++---------
 pkgs/misc/logging/beats/7.x.nix               |   8 -
 pkgs/servers/search/elasticsearch/7.x.nix     | 106 -------
 .../search/elasticsearch/es-home-6.x.patch    |  26 --
 pkgs/servers/search/elasticsearch/plugins.nix | 112 ++------
 pkgs/tools/misc/logstash/7.x.nix              |   8 -
 pkgs/top-level/all-packages.nix               |   8 +-
 9 files changed, 172 insertions(+), 379 deletions(-)
 delete mode 100644 pkgs/servers/search/elasticsearch/7.x.nix
 delete mode 100644 pkgs/servers/search/elasticsearch/es-home-6.x.patch

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d85eb4a4746a..b13b33c3a9c5 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -640,6 +640,8 @@
 
 - The Dawarich web service now uses systemd socket activation. With [`services.dawarich.configureNginx`](#opt-services.dawarich.configureNginx) enabled (the default), it listens on the Unix socket [`services.dawarich.unixSocket`](#opt-services.dawarich.unixSocket) and no longer on TCP port 3000. Set [`services.dawarich.webPort`](#opt-services.dawarich.webPort) to keep listening on the TCP port as well.
 
+- `elasticsearch`, `logstash`, `auditbeat`, `filebeat`, `heartbeat`, `metricbeat` and `packetbeat` have been updated from 7.17 to 8.19. The `ingest-attachment`, `repository-s3` and `repository-gcs` plugins are now part of Elasticsearch, so their `elasticsearchPlugins` attributes have been removed.
+
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
index 7813f154ecd6..21dc1a1380d4 100644
--- a/nixos/modules/services/search/elasticsearch.nix
+++ b/nixos/modules/services/search/elasticsearch.nix
@@ -11,12 +11,13 @@ let
   cfg = config.services.elasticsearch;
 
   es7 = builtins.compareVersions cfg.package.version "7" >= 0;
+  es8 = builtins.compareVersions cfg.package.version "8" >= 0;
 
   esConfig = ''
     network.host: ${cfg.listenAddress}
     cluster.name: ${cfg.cluster_name}
     ${lib.optionalString cfg.single_node "discovery.type: single-node"}
-    ${lib.optionalString (cfg.single_node && es7) "gateway.auto_import_dangling_indices: true"}
+    ${lib.optionalString (cfg.single_node && es7 && !es8) "gateway.auto_import_dangling_indices: true"}
 
     http.port: ${toString cfg.port}
     transport.port: ${toString cfg.tcp_port}
@@ -217,8 +218,16 @@ in
       '';
       postStart = ''
         # Make sure elasticsearch is up and running before dependents
-        # are started
-        while ! ${pkgs.curl}/bin/curl -sS -f http://${cfg.listenAddress}:${toString cfg.port} 2>/dev/null; do
+        # are started. Any HTTP response counts, as security can be enabled
+        # through `extraConf`.
+        while true; do
+          for scheme in http https; do
+            code=$(${pkgs.curl}/bin/curl -ksS -o /dev/null -w '%{http_code}' \
+              "$scheme://${cfg.listenAddress}:${toString cfg.port}" 2>/dev/null || true)
+            if [ -n "$code" ] && [ "$code" != "000" ]; then
+              exit 0
+            fi
+          done
           sleep 1
         done
       '';
diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
index d10eb1192c89..12307cf75d9e 100644
--- a/nixos/tests/elk.nix
+++ b/nixos/tests/elk.nix
@@ -1,6 +1,4 @@
-# To run the test on the unfree ELK use the following command:
-# cd path/to/nixpkgs
-# NIXPKGS_ALLOW_UNFREE=1 nix-build -A nixosTests.elk.unfree.ELK-7
+# nix-build -A nixosTests.elk.ELK-8
 
 {
   system ? builtins.currentSystem,
@@ -11,7 +9,14 @@
 let
   inherit (pkgs) lib;
 
-  esUrl = "http://localhost:9200";
+  certs = import ./common/acme/server/snakeoil-certs.nix;
+  esUrl = "https://${certs.domain}:9200";
+  hosts = [ esUrl ];
+  username = "elastic";
+  password = "changeme";
+  caPath = "${certs.ca.cert}";
+  curlAuth = "--cacert ${caPath} -u elastic:${password}";
+  ssl.certificate_authorities = [ caPath ];
 
   mkElkTest =
     name: elk:
@@ -24,7 +29,7 @@ let
       };
       nodes = {
         one =
-          { pkgs, lib, ... }:
+          { pkgs, ... }:
           {
             # Not giving the machine at least 2060MB results in elasticsearch failing with the following error:
             #
@@ -43,23 +48,9 @@ let
             # For querying JSON objects returned from elasticsearch and kibana.
             environment.systemPackages = [ pkgs.jq ];
 
-            services = {
+            networking.hosts."127.0.0.1" = [ certs.domain ];
 
-              journalbeat = {
-                enable = elk ? journalbeat;
-                package = elk.journalbeat;
-                extraConfig = pkgs.lib.mkOptionDefault ''
-                  logging:
-                    to_syslog: true
-                    level: warning
-                    metrics.enabled: false
-                  output.elasticsearch:
-                    hosts: [ "127.0.0.1:9200" ]
-                  journalbeat.inputs:
-                  - paths: []
-                    seek: cursor
-                '';
-              };
+            services = {
 
               filebeat = {
                 enable = elk ? filebeat;
@@ -75,6 +66,14 @@ let
 
                 settings = {
                   logging.level = "info";
+                  output.elasticsearch = {
+                    inherit
+                      hosts
+                      password
+                      ssl
+                      username
+                      ;
+                  };
                 };
               };
 
@@ -103,7 +102,12 @@ let
                 };
                 settings = {
                   output.elasticsearch = {
-                    hosts = [ "127.0.0.1:9200" ];
+                    inherit
+                      hosts
+                      password
+                      ssl
+                      username
+                      ;
                   };
                 };
               };
@@ -111,6 +115,11 @@ let
               logstash = {
                 enable = true;
                 package = elk.logstash;
+                # The NixOS module runs logstash as root, which logstash 8+
+                # refuses by default.
+                extraSettings = ''
+                  allow_superuser: true
+                '';
                 inputConfig = ''
                   exec { command => "echo -n flowers" interval => 1 type => "test" }
                   exec { command => "echo -n dragons" interval => 1 type => "test" }
@@ -127,6 +136,10 @@ let
                   }
                   elasticsearch {
                     hosts => [ "${esUrl}" ]
+                    user => "${username}"
+                    password => "${password}"
+                    ssl_enabled => true
+                    ssl_certificate_authorities => [ "${caPath}" ]
                   }
                 '';
               };
@@ -134,6 +147,15 @@ let
               elasticsearch = {
                 enable = true;
                 package = elk.elasticsearch;
+                # HTTPS without transport TLS (use loopback)
+                extraConf = ''
+                  xpack.security.enabled: true
+                  xpack.security.enrollment.enabled: false
+                  xpack.security.http.ssl.enabled: true
+                  xpack.security.http.ssl.certificate: http.crt
+                  xpack.security.http.ssl.key: http.key
+                  xpack.security.transport.ssl.enabled: false
+                '';
               };
 
               elasticsearch-curator = {
@@ -164,135 +186,119 @@ let
                 '';
               };
             };
+
+            # Provision certificate + password
+            systemd.services.elasticsearch.preStart = lib.mkAfter ''
+              cp ${certs.${certs.domain}.cert} /var/lib/elasticsearch/config/http.crt
+              cp ${certs.${certs.domain}.key} /var/lib/elasticsearch/config/http.key
+              echo -n '${password}' \
+                | ${elk.elasticsearch}/bin/elasticsearch-keystore add -x -f bootstrap.password
+              chown -R elasticsearch:elasticsearch /var/lib/elasticsearch/config
+            '';
           };
       };
 
       passthru.elkPackages = elk;
-      testScript =
-        let
-          valueObject = lib.optionalString (lib.versionAtLeast elk.elasticsearch.version "7") ".value";
-        in
-        ''
-          import json
+      testScript = ''
+        import json
 
 
-          def expect_hits(message):
-              dictionary = {"query": {"match": {"message": message}}}
-              return (
-                  "curl --silent --show-error --fail-with-body '${esUrl}/_search' "
-                  + "-H 'Content-Type: application/json' "
-                  + "-d '{}' ".format(json.dumps(dictionary))
-                  + " | tee /dev/console"
-                  + " | jq -es 'if . == [] then null else .[] | .hits.total${valueObject} > 0 end'"
-              )
+        def expect_hits(message):
+            dictionary = {"query": {"match": {"message": message}}}
+            return (
+                "curl --silent --show-error --fail-with-body ${curlAuth} '${esUrl}/_search' "
+                + "-H 'Content-Type: application/json' "
+                + "-d '{}' ".format(json.dumps(dictionary))
+                + " | tee /dev/console"
+                + " | jq -es 'if . == [] then null else .[] | .hits.total.value > 0 end'"
+            )
 
 
-          def expect_no_hits(message):
-              dictionary = {"query": {"match": {"message": message}}}
-              return (
-                  "curl --silent --show-error --fail-with-body '${esUrl}/_search' "
-                  + "-H 'Content-Type: application/json' "
-                  + "-d '{}' ".format(json.dumps(dictionary))
-                  + " | tee /dev/console"
-                  + " | jq -es 'if . == [] then null else .[] | .hits.total${valueObject} == 0 end'"
-              )
+        def expect_no_hits(message):
+            dictionary = {"query": {"match": {"message": message}}}
+            return (
+                "curl --silent --show-error --fail-with-body ${curlAuth} '${esUrl}/_search' "
+                + "-H 'Content-Type: application/json' "
+                + "-d '{}' ".format(json.dumps(dictionary))
+                + " | tee /dev/console"
+                + " | jq -es 'if . == [] then null else .[] | .hits.total.value == 0 end'"
+            )
 
 
-          def has_metricbeat():
-              dictionary = {"query": {"match": {"event.dataset": {"query": "system.cpu"}}}}
-              return (
-                  "curl --silent --show-error --fail-with-body '${esUrl}/_search' "
-                  + "-H 'Content-Type: application/json' "
-                  + "-d '{}' ".format(json.dumps(dictionary))
-                  + " | tee /dev/console"
-                  + " | jq -es 'if . == [] then null else .[] | .hits.total${valueObject} > 0 end'"
-              )
+        def has_metricbeat():
+            dictionary = {"query": {"match": {"event.dataset": {"query": "system.cpu"}}}}
+            return (
+                "curl --silent --show-error --fail-with-body ${curlAuth} '${esUrl}/_search' "
+                + "-H 'Content-Type: application/json' "
+                + "-d '{}' ".format(json.dumps(dictionary))
+                + " | tee /dev/console"
+                + " | jq -es 'if . == [] then null else .[] | .hits.total.value > 0 end'"
+            )
 
 
-          start_all()
+        start_all()
 
-          one.wait_for_unit("elasticsearch.service")
-          one.wait_for_open_port(9200)
+        one.wait_for_unit("elasticsearch.service")
+        one.wait_for_open_port(9200)
 
-          # Continue as long as the status is not "red". The status is probably
-          # "yellow" instead of "green" because we are using a single elasticsearch
-          # node which elasticsearch considers risky.
-          #
-          # TODO: extend this test with multiple elasticsearch nodes
-          #       and see if the status turns "green".
-          one.wait_until_succeeds(
-              "curl --silent --show-error --fail-with-body '${esUrl}/_cluster/health'"
-              + " | jq -es 'if . == [] then null else .[] | .status != \"red\" end'"
-          )
+        # Continue as long as the status is not "red". The status is probably
+        # "yellow" instead of "green" because we are using a single elasticsearch
+        # node which elasticsearch considers risky.
+        #
+        # TODO: extend this test with multiple elasticsearch nodes
+        #       and see if the status turns "green".
+        one.wait_until_succeeds(
+            "curl --silent --show-error --fail-with-body ${curlAuth} '${esUrl}/_cluster/health'"
+            + " | jq -es 'if . == [] then null else .[] | .status != \"red\" end'"
+        )
 
-          with subtest("Perform some simple logstash tests"):
-              one.wait_for_unit("logstash.service")
-              one.wait_until_succeeds("cat /tmp/logstash.out | grep flowers")
-              one.wait_until_succeeds("cat /tmp/logstash.out | grep -v dragons")
+        with subtest("Perform some simple logstash tests"):
+            one.wait_for_unit("logstash.service")
+            one.wait_until_succeeds("cat /tmp/logstash.out | grep flowers")
+            one.wait_until_succeeds("cat /tmp/logstash.out | grep -v dragons")
 
-          with subtest("Metricbeat is running"):
-              one.wait_for_unit("metricbeat.service")
+        with subtest("Metricbeat is running"):
+            one.wait_for_unit("metricbeat.service")
 
-          with subtest("Metricbeat metrics arrive in elasticsearch"):
-              one.wait_until_succeeds(has_metricbeat())
+        with subtest("Metricbeat metrics arrive in elasticsearch"):
+            one.wait_until_succeeds(has_metricbeat())
 
-          with subtest("Logstash messages arive in elasticsearch"):
-              one.wait_until_succeeds(expect_hits("flowers"))
-              one.wait_until_succeeds(expect_no_hits("dragons"))
+        with subtest("Logstash messages arive in elasticsearch"):
+            one.wait_until_succeeds(expect_hits("flowers"))
+            one.wait_until_succeeds(expect_no_hits("dragons"))
 
-        ''
-        + lib.optionalString (elk ? journalbeat) ''
-          with subtest(
-              "A message logged to the journal is ingested by elasticsearch via journalbeat"
-          ):
-              one.wait_for_unit("journalbeat.service")
-              one.execute("echo 'Supercalifragilisticexpialidocious' | systemd-cat")
-              one.wait_until_succeeds(
-                  expect_hits("Supercalifragilisticexpialidocious")
-              )
-        ''
-        + lib.optionalString (elk ? filebeat) ''
-          with subtest(
-              "A message logged to the journal is ingested by elasticsearch via filebeat"
-          ):
-              one.wait_for_unit("filebeat.service")
-              one.execute("echo 'Superdupercalifragilisticexpialidocious' | systemd-cat")
-              one.wait_until_succeeds(
-                  expect_hits("Superdupercalifragilisticexpialidocious")
-              )
-              one.execute(
-                  "echo 'SuperdupercalifragilisticexpialidociousIndeed' >> /var/lib/filebeat/test"
-              )
-              one.wait_until_succeeds(
-                  expect_hits("SuperdupercalifragilisticexpialidociousIndeed")
-              )
-        ''
-        + lib.optionalString (elk ? elasticsearch-curator) ''
-          with subtest("Elasticsearch-curator works"):
-              one.systemctl("stop logstash")
-              one.systemctl("start elasticsearch-curator")
-              one.wait_until_succeeds(
-                  '! curl --silent --show-error --fail-with-body "${esUrl}/_cat/indices" | grep logstash | grep ^'
-              )
-        '';
+      ''
+      + lib.optionalString (elk ? filebeat) ''
+        with subtest(
+            "A message logged to the journal is ingested by elasticsearch via filebeat"
+        ):
+            one.wait_for_unit("filebeat.service")
+            one.execute("echo 'Superdupercalifragilisticexpialidocious' | systemd-cat")
+            one.wait_until_succeeds(
+                expect_hits("Superdupercalifragilisticexpialidocious")
+            )
+            one.execute(
+                "echo 'SuperdupercalifragilisticexpialidociousIndeed' >> /var/lib/filebeat/test"
+            )
+            one.wait_until_succeeds(
+                expect_hits("SuperdupercalifragilisticexpialidociousIndeed")
+            )
+      ''
+      + lib.optionalString (elk ? elasticsearch-curator) ''
+        with subtest("Elasticsearch-curator works"):
+            one.systemctl("stop logstash")
+            one.systemctl("start elasticsearch-curator")
+            one.wait_until_succeeds(
+                '! curl --silent --show-error --fail-with-body ${curlAuth} "${esUrl}/_cat/indices" | grep logstash | grep ^'
+            )
+      '';
     } { inherit pkgs system; };
 in
 {
-  # We currently only package upstream binaries.
-  # Feel free to package an SSPL licensed source-based package!
-  # ELK-7 = mkElkTest "elk-7-oss" {
-  #   name = "elk-7";
-  #   elasticsearch = pkgs.elasticsearch7-oss;
-  #   logstash      = pkgs.logstash7-oss;
-  #   filebeat      = pkgs.filebeat7;
-  #   metricbeat    = pkgs.metricbeat7;
-  # };
-  unfree = lib.dontRecurseIntoAttrs {
-    ELK-7 = mkElkTest "elk-7" {
-      elasticsearch = pkgs.elasticsearch7;
-      logstash = pkgs.logstash7;
-      filebeat = pkgs.filebeat7;
-      metricbeat = pkgs.metricbeat7;
-    };
+  ELK-8 = mkElkTest "elk-8" {
+    elasticsearch = pkgs.elasticsearch8;
+    logstash = pkgs.logstash8;
+    filebeat = pkgs.filebeat8;
+    metricbeat = pkgs.metricbeat8;
   };
 }
diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
index 3edff0c66936..8f31122c6b35 100644
--- a/pkgs/misc/logging/beats/7.x.nix
+++ b/pkgs/misc/logging/beats/7.x.nix
@@ -4,9 +4,7 @@
   elk7Version,
   buildGoModule,
   libpcap,
-  nixosTests,
   systemdLibs,
-  config,
 }:
 
 let
@@ -62,12 +60,6 @@ rec {
   };
   metricbeat7 = beat "metricbeat" {
     meta.description = "Lightweight shipper for metrics";
-    passthru.tests = lib.optionalAttrs config.allowUnfree (
-      assert metricbeat7.drvPath == nixosTests.elk.unfree.ELK-7.elkPackages.metricbeat.drvPath;
-      {
-        elk = nixosTests.elk.unfree.ELK-7;
-      }
-    );
   };
   packetbeat7 = beat "packetbeat" {
     buildInputs = [ libpcap ];
diff --git a/pkgs/servers/search/elasticsearch/7.x.nix b/pkgs/servers/search/elasticsearch/7.x.nix
deleted file mode 100644
index 2d87b17951be..000000000000
--- a/pkgs/servers/search/elasticsearch/7.x.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  elk7Version,
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  jre_headless,
-  util-linux,
-  gnugrep,
-  coreutils,
-  autoPatchelfHook,
-  zlib,
-}:
-
-let
-  info = lib.splitString "-" stdenv.hostPlatform.system;
-  arch = lib.elemAt info 0;
-  plat = lib.elemAt info 1;
-  hashes = {
-    x86_64-linux = "sha512-xlbdx/fFQxilECdDiN80U+s+huBowo9Qf5tDIYwZ1z9gUCriNL0rMNDkvzUDL73BEI3WMFMqHdbi3cn7b5l9gA==";
-    aarch64-linux = "sha512-MPrDfBMcwNCgWW8dpOeAtlz9Odfk/0z8i+Rn08hTp35kU849KdPQLTmexlvnf/jVwqfwzN2xWJtNF0sQO26pUA==";
-    aarch64-darwin = "sha512-uq5VVwvbOX4Rv32iLFw+RalFPBxQqA+1hBjFw3svzOaD1caOOrGHD4lJVHFxsFw0xl//AZuSG7S3r7Eh9AmWvQ==";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "elasticsearch";
-  version = elk7Version;
-
-  src = fetchurl {
-    url = "https://artifacts.elastic.co/downloads/elasticsearch/${pname}-${version}-${plat}-${arch}.tar.gz";
-    hash = hashes.${stdenv.hostPlatform.system} or (throw "Unknown architecture");
-  };
-
-  patches = [ ./es-home-6.x.patch ];
-
-  postPatch = ''
-    substituteInPlace bin/elasticsearch-env --replace \
-      "ES_CLASSPATH=\"\$ES_HOME/lib/*\"" \
-      "ES_CLASSPATH=\"$out/lib/*\""
-
-    substituteInPlace bin/elasticsearch-cli --replace \
-      "ES_CLASSPATH=\"\$ES_CLASSPATH:\$ES_HOME/\$additional_classpath_directory/*\"" \
-      "ES_CLASSPATH=\"\$ES_CLASSPATH:$out/\$additional_classpath_directory/*\""
-  '';
-
-  nativeBuildInputs = [
-    makeWrapper
-  ]
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin) autoPatchelfHook;
-
-  buildInputs = [
-    jre_headless
-    util-linux
-    zlib
-  ];
-
-  runtimeDependencies = [ zlib ];
-
-  installPhase = ''
-    mkdir -p $out
-    cp -R bin config lib modules plugins $out
-
-    chmod +x $out/bin/*
-
-    substituteInPlace $out/bin/elasticsearch \
-      --replace 'bin/elasticsearch-keystore' "$out/bin/elasticsearch-keystore"
-
-    wrapProgram $out/bin/elasticsearch \
-      --prefix PATH : "${
-        lib.makeBinPath [
-          util-linux
-          coreutils
-          gnugrep
-        ]
-      }" \
-      --set JAVA_HOME "${jre_headless}"
-
-    wrapProgram $out/bin/elasticsearch-plugin --set JAVA_HOME "${jre_headless}"
-  '';
-
-  passthru = {
-    enableUnfree = true;
-  };
-
-  meta = {
-    description = "Open Source, Distributed, RESTful Search Engine";
-    sourceProvenance = with lib.sourceTypes; [
-      binaryBytecode
-      binaryNativeCode
-    ];
-    license = lib.licenses.elastic20;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      basvandijk
-    ];
-    knownVulnerabilities = [
-      "Elasticsearch 7 is EOL since January 15 2026"
-      "CVE-2026-63144"
-      "CVE-2026-56145"
-      "CVE-2026-63263"
-      "CVE-2026-56144"
-      "CVE-2026-63140"
-      "CVE-2026-63136"
-    ];
-  };
-}
diff --git a/pkgs/servers/search/elasticsearch/es-home-6.x.patch b/pkgs/servers/search/elasticsearch/es-home-6.x.patch
deleted file mode 100644
index aba8d396a69c..000000000000
--- a/pkgs/servers/search/elasticsearch/es-home-6.x.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff -Naur a/bin/elasticsearch-env b/bin/elasticsearch-env
---- a/bin/elasticsearch-env	2017-12-12 13:31:51.000000000 +0100
-+++ b/bin/elasticsearch-env	2017-12-18 19:51:12.282809695 +0100
-@@ -19,18 +19,10 @@
-   fi
- done
- 
--# determine Elasticsearch home; to do this, we strip from the path until we find
--# bin, and then strip bin (there is an assumption here that there is no nested
--# directory under bin also named bin)
--ES_HOME=`dirname "$SCRIPT"`
--
--# now make ES_HOME absolute
--ES_HOME=`cd "$ES_HOME"; pwd`
--
--while [ "`basename "$ES_HOME"`" != "bin" ]; do
--  ES_HOME=`dirname "$ES_HOME"`
--done
--ES_HOME=`dirname "$ES_HOME"`
-+if [ -z "$ES_HOME" ]; then
-+    echo "You must set the ES_HOME var" >&2
-+    exit 1
-+fi
- 
- # now set the classpath
- ES_CLASSPATH="$ES_HOME/lib/*"
diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
index e432fc366296..e87c63f09124 100644
--- a/pkgs/servers/search/elasticsearch/plugins.nix
+++ b/pkgs/servers/search/elasticsearch/plugins.nix
@@ -4,6 +4,7 @@
   stdenv,
   fetchurl,
   unzip,
+  bash,
   elasticsearch,
 }:
 
@@ -17,7 +18,7 @@ let
         mkdir -p $out/config
         mkdir -p $out/plugins
         ln -s ${elasticsearch}/lib ${elasticsearch}/modules $out
-        ES_HOME=$out ${elasticsearch}/bin/elasticsearch-plugin install --batch -v file://$src
+        ES_HOME=$out ${bash}/bin/bash ${elasticsearch}/bin/elasticsearch-plugin install --batch -v file://$src
         rm $out/lib $out/modules
       '',
       ...
@@ -31,7 +32,10 @@ let
         # Work around the "unpacker appears to have produced no directories"
         # case that happens when the archive doesn't have a subdirectory.
         sourceRoot = ".";
-        nativeBuildInputs = [ unzip ];
+        nativeBuildInputs = [
+          unzip
+          bash
+        ];
         meta = a.meta // {
           platforms = elasticsearch.meta.platforms;
           maintainers = a.meta.maintainers or [ ];
@@ -48,8 +52,8 @@ in
     src = fetchurl {
       url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${version}.zip";
       hash =
-        if version == "7.17.27" then
-          "sha256-HGHhcWj+6IWZ9kQCGJD7HmmvwqYV1zjN0tCsEpN4IAA="
+        if version == "8.19.25" then
+          "sha512-UPZ434y1FVu8bYEId5NbK1eeDgYrRJsnSt4VQaruY0/xoggi+b8MRn3gIjZ7KITiPoBW3wC2/SaZXhZ9LG3wkQ=="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -66,8 +70,8 @@ in
     src = fetchurl {
       url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${version}.zip";
       hash =
-        if version == "7.17.27" then
-          "sha256-j0WXuGmE3bRNBnDx/uWxfWrIUrdatDt52ASj8m3mrVg="
+        if version == "8.19.25" then
+          "sha512-YHT+yDxbKBiwNK4nrk03iB4Lc++Wc6jtLqguzB+TJjRhPgiyaxsWWStRnD4mX4I7jnrn7+JpFb3QJPoQ86U/1Q=="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -84,8 +88,8 @@ in
     src = fetchurl {
       url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${version}.zip";
       hash =
-        if version == "7.17.27" then
-          "sha256-X8b8z9LznJQ24aF9GugRuDz1c9buqT7QGS3jhuDbYBM="
+        if version == "8.19.25" then
+          "sha512-dbc49HhrLI7oRh96b/SNGPZBxAo3BgSJCtoX+bB+svKZbpcFnW40yxlr8Ci+ybLirDxT0JQbveNw8IiyPpNPTQ=="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -102,8 +106,8 @@ in
     src = fetchurl {
       url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${version}.zip";
       hash =
-        if version == "7.17.27" then
-          "sha256-0hHHkywdpjKqzZ9vFqQ9B2aLCky17AYzFcSiaz/zGSw="
+        if version == "8.19.25" then
+          "sha512-rcYv0lfuM0b79JleFO5nb1+W0DETuSpph6gU/yf8CUGQjqVWLMDvSX/iQHNmv84iyPbgwTQgBWYgrq3UhDtSGA=="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -120,8 +124,8 @@ in
     src = fetchurl {
       url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${version}.zip";
       hash =
-        if version == "7.17.27" then
-          "sha256-44p0Pn0mYKR5hWtC8jdaUbh9mbUGiHN9PK98ZT1jQFY="
+        if version == "8.19.25" then
+          "sha512-9TZh9Tt1/EPejG/q3zMIrhwZ3a33lGmyXOFKe1l66oHF3ohJhK8osuHB2MxOp80C0U96ybAMOezNcl8SCGPWyA=="
         else
           throw "unsupported version ${version} for plugin ${pluginName}";
     };
@@ -132,87 +136,11 @@ in
     };
   };
 
-  ingest-attachment = esPlugin rec {
-    pluginName = "ingest-attachment";
-    version = esVersion;
-    src = fetchurl {
-      url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${version}.zip";
-      hash =
-        if version == "7.17.27" then
-          "sha256-i+fGO7Ic2Wm/COfPGeRhiJ99Os+rLRYgs/pSepQr68g="
-        else
-          throw "unsupported version ${version} for plugin ${pluginName}";
-    };
-    meta = {
-      homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/ingest-attachment";
-      description = "Ingest processor that uses Apache Tika to extract contents";
-      license = lib.licenses.asl20;
-    };
-  };
-
-  repository-s3 = esPlugin rec {
-    pluginName = "repository-s3";
-    version = esVersion;
-    src = fetchurl {
-      url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${esVersion}.zip";
-      hash =
-        if version == "7.17.27" then
-          "sha256-o2T0Dd2RqVh99wDPJMEvpnEpFFjz0lQrN9yAVJfiSGY="
-        else
-          throw "unsupported version ${version} for plugin ${pluginName}";
-    };
-    meta = {
-      homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/repository-s3";
-      description = "S3 repository plugin adds support for using AWS S3 as a repository for Snapshot/Restore";
-      license = lib.licenses.asl20;
-    };
-  };
-
-  repository-gcs = esPlugin rec {
-    pluginName = "repository-gcs";
-    version = esVersion;
-    src = fetchurl {
-      url = "https://artifacts.elastic.co/downloads/elasticsearch-plugins/${pluginName}/${pluginName}-${esVersion}.zip";
-      hash =
-        if version == "7.17.27" then
-          "sha256-CWyQuzf2fP9BSIUWL/jxkxrXwdvHyujEINDNhY3FKNI="
-        else
-          throw "unsupported version ${version} for plugin ${pluginName}";
-    };
-    meta = {
-      homepage = "https://github.com/elastic/elasticsearch/tree/master/plugins/repository-gcs";
-      description = "GCS repository plugin adds support for using Google Cloud Storage as a repository for Snapshot/Restore";
-      license = lib.licenses.asl20;
-    };
-  };
-
-  search-guard =
-    let
-      majorVersion = lib.head (builtins.splitVersion esVersion);
-    in
-    esPlugin rec {
-      pluginName = "search-guard";
-      version =
-        # https://docs.search-guard.com/latest/search-guard-versions
-        if esVersion == "7.17.27" then
-          "${esVersion}-53.10.0"
-        else
-          throw "unsupported version ${esVersion} for plugin ${pluginName}";
-      src =
-        if esVersion == "7.17.27" then
-          fetchurl {
-            url = "https://maven.search-guard.com/search-guard-suite-release/com/floragunn/search-guard-suite-plugin/${version}/search-guard-suite-plugin-${version}.zip";
-            hash = "sha256-M1yJ8OD+mDq2uEiK6pvsMxUQMrg6o5A4xEPX8nDt1Rs=";
-          }
-        else
-          throw "unsupported version ${version} for plugin ${pluginName}";
-      meta = {
-        homepage = "https://search-guard.com";
-        description = "Elasticsearch plugin that offers encryption, authentication, and authorisation";
-        license = lib.licenses.asl20;
-      };
-    };
 }
 // lib.optionalAttrs config.allowAliases {
   analysis-lemmagen = throw "elasticsearchPlugins.analysis-lemmagen has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
+  ingest-attachment = throw "elasticsearchPlugins.ingest-attachment was merged into Elasticsearch core in 8.0 and no longer ships separately."; # Added 2026-05-30
+  repository-gcs = throw "elasticsearchPlugins.repository-gcs was merged into Elasticsearch core in 8.0 and no longer ships separately."; # Added 2026-05-30
+  repository-s3 = throw "elasticsearchPlugins.repository-s3 was merged into Elasticsearch core in 8.0 and no longer ships separately."; # Added 2026-05-30
+  search-guard = throw "elasticsearchPlugins.search-guard does not yet have a release compatible with Elasticsearch ${esVersion}; latest Search Guard FLX supports up to 8.19.14."; # Added 2026-05-30
 }
diff --git a/pkgs/tools/misc/logstash/7.x.nix b/pkgs/tools/misc/logstash/7.x.nix
index 6ec8ed207a4e..c7475a74f9c9 100644
--- a/pkgs/tools/misc/logstash/7.x.nix
+++ b/pkgs/tools/misc/logstash/7.x.nix
@@ -1,12 +1,10 @@
 {
-  config,
   elk7Version,
   enableUnfree ? true,
   lib,
   stdenv,
   fetchurl,
   makeWrapper,
-  nixosTests,
   jre,
 }:
 
@@ -77,12 +75,6 @@ let
         basvandijk
       ];
     };
-    passthru.tests = lib.optionalAttrs (config.allowUnfree && enableUnfree) (
-      assert this.drvPath == nixosTests.elk.unfree.ELK-7.elkPackages.logstash.drvPath;
-      {
-        elk = nixosTests.elk.unfree.ELK-7;
-      }
-    );
   };
 in
 this
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39ff38edf62f..f71e5f9ec0b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1823,15 +1823,11 @@ with pkgs;
     mkDerivation = buildEmscriptenPackage;
   };
 
-  # The latest version used by elasticsearch, logstash, kibana and the beats from elastic.
+  # The latest version used by logstash and the beats from elastic.
   # When updating make sure to update all plugins or they will break!
   elk7Version = "7.17.27";
 
-  elasticsearch7 = callPackage ../servers/search/elasticsearch/7.x.nix {
-    util-linux = util-linuxMinimal;
-    jre_headless = jdk11_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
-  };
-  elasticsearch = elasticsearch7;
+  elasticsearch = elasticsearch8;
 
   elasticsearchPlugins = recurseIntoAttrs (
     callPackage ../servers/search/elasticsearch/plugins.nix { }
