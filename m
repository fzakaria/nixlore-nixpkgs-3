From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.logstash: default options, examples and address update
Date: Wed, 21 Dec 2016 11:55:13 +0000
Message-ID: <21311.c268505123@nixpkgs.nixlore.dev>
In-Reply-To: <21311@nixpkgs.nixlore.dev>
References: <21311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21311#issuecomment-268505123
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated to this patch, but the tests currently fail for me:
```
$  nix-build '<nixpkgs/nixos/tests/logstash.nix>'
NameError: uninitialized constant Jars
one# [   32.497571] logstash[677]:   const_missing at org/jruby/RubyModule.java:2719
one# [   32.498752] logstash[677]:     require_jar at /nix/store/5axbmfa473x1iiyka3qrdvqcz6hkj18n-logstash-2.4.0/lib/bootstrap/patches/jar_dependencies.rb:5
one# [   32.501440] logstash[677]:          (root) at /nix/store/5axbmfa473x1iiyka3qrdvqcz6hkj18n-logstash-2.4.0/vendor/jruby/lib/ruby/shared/jopenssl/load.rb:13
one# [   32.505639] logstash[677]:         require at org/jruby/RubyKernel.java:1040
one# [   32.507431] logstash[677]:          (root) at /nix/store/5axbmfa473x1iiyka3qrdvqcz6hkj18n-logstash-2.4.0/vendor/jruby/lib/ruby/shared/openssl.rb:1
one# [   32.512397] logstash[677]:         require at org/jruby/RubyKernel.java:1040
one# [   32.516173] logstash[677]:          (root) at /nix/store/5axbmfa473x1iiyka3qrdvqcz6hkj18n-logstash-2.4.0/vendor/jruby/lib/ruby/shared/openssl.rb:1
one# [   32.521032] logstash[677]:         require at org/jruby/RubyKernel.java:1040
one# [   32.522909] logstash[677]:          (root) at /nix/store/5axbmfa473x1iiyka3qrdvqcz6hkj18n-logstash-2.4.0/vendor/bundle/jruby/1.9/gems/logstash-core-2.4.0-java/lib/logstash/patches/str
onger_openssl_defaults.rb:1
one# [   32.525991] logstash[677]:         require at org/jruby/RubyKernel.java:1040
one# [   32.527777] logstash[677]:          (root) at /nix/store/5axbmfa473x1iiyka3qrdvqcz6hkj18n-logstash-2.4.0/vendor/bundle/jruby/1.9/gems/logstash-core-2.4.0-java/lib/logstash/patches/str
onger_openssl_defaults.rb:2
one# [   32.530681] logstash[677]:         require at org/jruby/RubyKernel.java:1040
one# [   32.532471] logstash[677]:          (root) at /nix/store/5axbmfa473x1iiyka3qrdvqcz6hkj18n-logstash-2.4.0/vendor/bundle/jruby/1.9/gems/logstash-core-2.4.0-java/lib/logstash/patches.rb:
1
one# [   32.537405] logstash[677]:         require at org/jruby/RubyKernel.java:1040
one# [   32.540805] logstash[677]:          (root) at /nix/store/5axbmfa473x1iiyka3qrdvqcz6hkj18n-logstash-2.4.0/lib/bootstrap/environment.rb:68
one# [   32.579793] systemd[1]: logstash.service: Main process exited, code=exited, status=1/FAILURE
```
The default configuration made logstash stopped after startup. Presumably stdin is closed in the service. I added user/group support so that logstash does not need to be run as root:
```patch
diff --git a/nixos/modules/services/logging/logstash.nix b/nixos/modules/services/logging/logstash.nix
index 74ad037834..b1a8aa8784 100644
--- a/nixos/modules/services/logging/logstash.nix
+++ b/nixos/modules/services/logging/logstash.nix
@@ -38,6 +38,16 @@ in
         description = "Logstash package to use.";
       };
 
+      extraGroups = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        example = ["systemd-journal"];
+        description = ''
+          List of groups which logstash user is added to. This might be used to
+          grant logstash access to certain types of logs.
+        '';
+      };
+
       plugins = mkOption {
         type = types.listOf types.path;
         default = [ ];
@@ -77,7 +87,7 @@ in
 
       inputConfig = mkOption {
         type = types.lines;
-        default = ''stdin { type => "example" }'';
+        default = ''file { path => "/var/log/boot.log" }'';
         description = "Logstash input configuration.";
         example = ''
           # Read from journal
@@ -123,12 +133,26 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
+    users.extraUsers.logstash = {
+      home = "/var/lib/logstash";
+      extraGroups = cfg.extraGroups;
+      createHome = true;
+    };
     systemd.services.logstash = with pkgs; {
       description = "Logstash Daemon";
       wantedBy = [ "multi-user.target" ];
-      environment = { JAVA_HOME = jre; };
+      environment = {
+        JAVA_HOME = jre;
+        HOME = "/var/lib/logstash";
+      };
       path = [ pkgs.bash ];
+      preStart = ''
+        install -d -m 755 -o logstash /var/lib/logstash
+        chown -R logstash /var/lib/logstash
+      '';
       serviceConfig = {
+        User = "logstash";
+        PermissionsStartOnly = true;
         ExecStart =
           "${cfg.package}/bin/logstash agent " +
           "-w ${toString cfg.filterWorkers} " +
```
