From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] Fold sensu plugins into default sensu bundle, add more plugins.
Date: Tue, 26 Apr 2016 09:00:42 +0000
Message-ID: <14995.patch.1a94b80040fe@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/1a94b80040feadbcbb22cfe921f6662888010821
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re #20490
---
 .../modules/flyingcircus/packages/default.nix |   1 -
 .../packages/sensu-plugins/.bundle/config     |   3 -
 .../packages/sensu-plugins/Gemfile            |   4 -
 .../packages/sensu-plugins/Gemfile.lock       |  65 -----
 .../packages/sensu-plugins/default.nix        |  19 --
 .../packages/sensu-plugins/gemset.nix         | 173 -----------
 .../packages/sensu-plugins/update.sh          |   5 -
 .../packages/sensu/.bundle/config             |   3 +-
 .../flyingcircus/packages/sensu/Gemfile       |   8 +-
 .../flyingcircus/packages/sensu/Gemfile.lock  |  61 +++-
 .../flyingcircus/packages/sensu/default.nix   |  16 +-
 .../flyingcircus/packages/sensu/gemset.nix    | 270 +++++++++++++++---
 .../flyingcircus/packages/sensu/update.sh     |   3 +-
 .../flyingcircus/services/sensu/client.nix    |  14 +-
 14 files changed, 329 insertions(+), 316 deletions(-)
 delete mode 100644 nixos/modules/flyingcircus/packages/sensu-plugins/.bundle/config
 delete mode 100644 nixos/modules/flyingcircus/packages/sensu-plugins/Gemfile
 delete mode 100644 nixos/modules/flyingcircus/packages/sensu-plugins/Gemfile.lock
 delete mode 100644 nixos/modules/flyingcircus/packages/sensu-plugins/default.nix
 delete mode 100644 nixos/modules/flyingcircus/packages/sensu-plugins/gemset.nix
 delete mode 100755 nixos/modules/flyingcircus/packages/sensu-plugins/update.sh

diff --git a/nixos/modules/flyingcircus/packages/default.nix b/nixos/modules/flyingcircus/packages/default.nix
index 2ce50f1ab58b..aaf63980e385 100644
--- a/nixos/modules/flyingcircus/packages/default.nix
+++ b/nixos/modules/flyingcircus/packages/default.nix
@@ -12,7 +12,6 @@
     percona = pkgs.callPackage ./percona.nix { boost = boost159; };
 
     sensu = pkgs.callPackage ./sensu { };
-    sensu_plugins = pkgs.callPackage ./sensu-plugins { };
     uchiwa = pkgs.callPackage ./uchiwa { };
 
   };
diff --git a/nixos/modules/flyingcircus/packages/sensu-plugins/.bundle/config b/nixos/modules/flyingcircus/packages/sensu-plugins/.bundle/config
deleted file mode 100644
index 2a984d53d45b..000000000000
--- a/nixos/modules/flyingcircus/packages/sensu-plugins/.bundle/config
+++ /dev/null
@@ -1,3 +0,0 @@
----
-BUNDLE_PATH: "/tmp/bundix/bundle"
-BUNDLE_DISABLE_SHARED_GEMS: '1'
diff --git a/nixos/modules/flyingcircus/packages/sensu-plugins/Gemfile b/nixos/modules/flyingcircus/packages/sensu-plugins/Gemfile
deleted file mode 100644
index 7bc55dc192bb..000000000000
--- a/nixos/modules/flyingcircus/packages/sensu-plugins/Gemfile
+++ /dev/null
@@ -1,4 +0,0 @@
-source 'https://rubygems.org'
-gem 'sensu-plugins-mailer', "0.1.2"
-gem 'sensu-plugins-ssl', "0.0.6"
-gem 'sensu-plugins-systemd', :git => 'https://github.com/nyxcharon/sensu-plugins-systemd.git'
diff --git a/nixos/modules/flyingcircus/packages/sensu-plugins/Gemfile.lock b/nixos/modules/flyingcircus/packages/sensu-plugins/Gemfile.lock
deleted file mode 100644
index 9b58694f044e..000000000000
--- a/nixos/modules/flyingcircus/packages/sensu-plugins/Gemfile.lock
+++ /dev/null
@@ -1,65 +0,0 @@
-GIT
-  remote: https://github.com/nyxcharon/sensu-plugins-systemd.git
-  revision: be972959c5f6cdc989b1122db72a4b10a1ecce77
-  specs:
-    sensu-plugins-systemd (0.0.1)
-      sensu-plugin (= 1.2.0)
-      systemd-bindings (= 0.0.1.1)
-
-GEM
-  remote: https://rubygems.org/
-  specs:
-    aws (2.10.2)
-      http_connection
-      uuidtools
-      xml-simple
-    domain_name (0.5.20160216)
-      unf (>= 0.0.5, < 1.0.0)
-    erubis (2.7.0)
-    http-cookie (1.0.2)
-      domain_name (~> 0.5)
-    http_connection (1.4.4)
-    json (1.8.3)
-    mail (2.6.3)
-      mime-types (>= 1.16, < 3)
-    mailgun-ruby (1.0.3)
-      json (~> 1.8)
-      rest-client (~> 1.6)
-    mime-types (2.99.1)
-    mixlib-cli (1.5.0)
-    netrc (0.11.0)
-    rest-client (1.8.0)
-      http-cookie (>= 1.0.2, < 2.0)
-      mime-types (>= 1.16, < 3.0)
-      netrc (~> 0.7)
-    ruby-dbus (0.11.0)
-    sensu-plugin (1.2.0)
-      json
-      mixlib-cli (>= 1.1.0)
-    sensu-plugins-mailer (0.1.2)
-      aws (= 2.10.2)
-      erubis (= 2.7.0)
-      mail (= 2.6.3)
-      mailgun-ruby (= 1.0.3)
-      sensu-plugin (= 1.2.0)
-    sensu-plugins-ssl (0.0.6)
-      rest-client (= 1.8.0)
-      sensu-plugin (= 1.2.0)
-    systemd-bindings (0.0.1.1)
-      ruby-dbus (= 0.11.0)
-    unf (0.1.4)
-      unf_ext
-    unf_ext (0.0.7.2)
-    uuidtools (2.1.5)
-    xml-simple (1.1.5)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  sensu-plugins-mailer (= 0.1.2)
-  sensu-plugins-ssl (= 0.0.6)
-  sensu-plugins-systemd!
-
-BUNDLED WITH
-   1.10.6
diff --git a/nixos/modules/flyingcircus/packages/sensu-plugins/default.nix b/nixos/modules/flyingcircus/packages/sensu-plugins/default.nix
deleted file mode 100644
index 0545cb14fbf9..000000000000
--- a/nixos/modules/flyingcircus/packages/sensu-plugins/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ lib, bundlerEnv, ruby_2_0, pkgs }:
-
-bundlerEnv {
-  name = "sensu-plugins";
-
-  ruby = ruby_2_0;
-
-  gemfile = ./Gemfile;
-  lockfile = ./Gemfile.lock;
-  gemset = ./gemset.nix;
-
-  meta = with lib; {
-    description = "Selected plugins from http://sensu-plugins.io/";
-    homepage    = http://sensu-plugins.io/;
-    maintainers = with maintainers; [ theuni ];
-    platforms   = platforms.unix;
-  };
-
-}
diff --git a/nixos/modules/flyingcircus/packages/sensu-plugins/gemset.nix b/nixos/modules/flyingcircus/packages/sensu-plugins/gemset.nix
deleted file mode 100644
index f1ec9ecc96b4..000000000000
--- a/nixos/modules/flyingcircus/packages/sensu-plugins/gemset.nix
+++ /dev/null
@@ -1,173 +0,0 @@
-{
-  xml-simple = {
-    source = {
-      sha256 = "0xlqplda3fix5pcykzsyzwgnbamb3qrqkgbrhhfz2a2fxhrkvhw8";
-      type = "gem";
-    };
-    version = "1.1.5";
-  };
-  uuidtools = {
-    source = {
-      sha256 = "0zjvq1jrrnzj69ylmz1xcr30skf9ymmvjmdwbvscncd7zkr8av5g";
-      type = "gem";
-    };
-    version = "2.1.5";
-  };
-  unf_ext = {
-    version = "0.0.7.2";
-    source = {
-      type = "gem";
-      remotes = ["https://rubygems.org"];
-      sha256 = "04d13bp6lyg695x94whjwsmzc2ms72d94vx861nx1y40k3817yp8";
-    };
-  };
-  unf = {
-    dependencies = ["unf_ext"];
-    source = {
-      sha256 = "0bh2cf73i2ffh4fcpdn9ir4mhq8zi50ik0zqa1braahzadx536a9";
-      type = "gem";
-    };
-    version = "0.1.4";
-  };
-  systemd-bindings = {
-    version = "0.0.1.1";
-    source = {
-      type = "gem";
-      remotes = ["https://rubygems.org"];
-      sha256 = "1bprj8njmzbshjmrabra3djhw6737hn9mm0n8sxb7wv1znpr7lds";
-    };
-  };
-  sensu-plugins-ssl = {
-    dependencies = ["rest-client" "sensu-plugin"];
-    source = {
-      sha256 = "15md1czbvpw1d63x91k1x4rwhsgd88shmx0pv8083bywl2c87yqq";
-      type = "gem";
-    };
-    version = "0.0.6";
-  };
-  sensu-plugins-mailer = {
-    dependencies = ["aws" "erubis" "mail" "mailgun-ruby" "sensu-plugin"];
-    source = {
-      sha256 = "0ysqwssa5jfn1wgsn9pmqiy85swkmk87xki4i7q3w260rl138bf9";
-      type = "gem";
-    };
-    version = "0.1.2";
-  };
-  sensu-plugin = {
-    dependencies = ["json" "mixlib-cli"];
-    source = {
-      sha256 = "1k8mkkwb70z2j5lq457y7lsh5hr8gzd53sjbavpqpfgy6g4bxrg8";
-      type = "gem";
-    };
-    version = "1.2.0";
-  };
-  ruby-dbus = {
-    version = "0.11.0";
-    source = {
-      type = "gem";
-      remotes = ["https://rubygems.org"];
-      sha256 = "1ga8q959i8j8iljnw9hgxnjlqz1q0f95p9r3hyx6r5fl657qbx8z";
-    };
-  };
-  rest-client = {
-    dependencies = ["http-cookie" "mime-types" "netrc"];
-    source = {
-      sha256 = "1m8z0c4yf6w47iqz6j2p7x1ip4qnnzvhdph9d5fgx081cvjly3p7";
-      type = "gem";
-    };
-    version = "1.8.0";
-  };
-  netrc = {
-    source = {
-      sha256 = "0gzfmcywp1da8nzfqsql2zqi648mfnx6qwkig3cv36n9m0yy676y";
-      type = "gem";
-    };
-    version = "0.11.0";
-  };
-  mixlib-cli = {
-    source = {
-      sha256 = "0im6jngj76azrz0nv69hgpy1af4smcgpfvmmwh5iwsqwa46zx0k0";
-      type = "gem";
-    };
-    version = "1.5.0";
-  };
-  mime-types = {
-    version = "2.99.1";
-    source = {
-      type = "gem";
-      remotes = ["https://rubygems.org"];
-      sha256 = "0lwxaah0kafigggdpp1hgswffsdsyy7y9cwhsfaw5irqx21823ip";
-    };
-  };
-  mailgun-ruby = {
-    dependencies = ["json" "rest-client"];
-    source = {
-      sha256 = "1aqa0ispfn27g20s8s517cykghycxps0bydqargx7687w6d320yb";
-      type = "gem";
-    };
-    version = "1.0.3";
-  };
-  mail = {
-    dependencies = ["mime-types"];
-    source = {
-      sha256 = "1nbg60h3cpnys45h7zydxwrl200p7ksvmrbxnwwbpaaf9vnf3znp";
-      type = "gem";
-    };
-    version = "2.6.3";
-  };
-  json = {
-    source = {
-      sha256 = "1nsby6ry8l9xg3yw4adlhk2pnc7i0h0rznvcss4vk3v74qg0k8lc";
-      type = "gem";
-    };
-    version = "1.8.3";
-  };
-  http_connection = {
-    source = {
-      sha256 = "0gj3imp4yyys5x2awym1nwy5qandmmpsjpf66m76d0gxfd4zznk9";
-      type = "gem";
-    };
-    version = "1.4.4";
-  };
-  http-cookie = {
-    dependencies = ["domain_name"];
-    source = {
-      sha256 = "0cz2fdkngs3jc5w32a6xcl511hy03a7zdiy988jk1sf3bf5v3hdw";
-      type = "gem";
-    };
-    version = "1.0.2";
-  };
-  erubis = {
-    source = {
-      sha256 = "1fj827xqjs91yqsydf0zmfyw9p4l2jz5yikg3mppz6d7fi8kyrb3";
-      type = "gem";
-    };
-    version = "2.7.0";
-  };
-  domain_name = {
-    version = "0.5.20160216";
-    source = {
-      type = "gem";
-      remotes = ["https://rubygems.org"];
-      sha256 = "0kwc0ddy28xjbrwzvcljxc6kxpyizdyj6788l82pli6ba2ihv26r";
-    };
-  };
-  aws = {
-    dependencies = ["http_connection" "uuidtools" "xml-simple"];
-    source = {
-      sha256 = "0fmlilz3gxml4frf5q0hnvrw9xfr7zhwfmac3f5k63czdf5qdzrc";
-      type = "gem";
-    };
-    version = "2.10.2";
-  };
-  sensu-plugins-systemd = {
-    version = "0.0.1";
-    source = {
-      type = "git";
-      url = "https://github.com/nyxcharon/sensu-plugins-systemd.git";
-      rev = "be972959c5f6cdc989b1122db72a4b10a1ecce77";
-      sha256 = "123fnj9yiwbzxax9c14zy5iwc3qaldn5nqibs9k0nysr9zwkygpa";
-      fetchSubmodules = false;
-    };
-  };
-}
\ No newline at end of file
diff --git a/nixos/modules/flyingcircus/packages/sensu-plugins/update.sh b/nixos/modules/flyingcircus/packages/sensu-plugins/update.sh
deleted file mode 100755
index b0dc8681dd6f..000000000000
--- a/nixos/modules/flyingcircus/packages/sensu-plugins/update.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-#!/bin/sh
-rm -f Gemfile.lock
-rm -rf /tmp/bundix
-nix-shell -p bundler -p openssl --command "bundler package --path /tmp/bundix/bundle"
-nix-shell -p bundix --command bundix
diff --git a/nixos/modules/flyingcircus/packages/sensu/.bundle/config b/nixos/modules/flyingcircus/packages/sensu/.bundle/config
index 96e7077507a5..bde4d89c2a15 100644
--- a/nixos/modules/flyingcircus/packages/sensu/.bundle/config
+++ b/nixos/modules/flyingcircus/packages/sensu/.bundle/config
@@ -1,3 +1,4 @@
 ---
-BUNDLE_PATH: "/tmp/vendor/bundle"
+BUNDLE_PATH: "/tmp/bundix/bundle"
 BUNDLE_DISABLE_SHARED_GEMS: '1'
+BUNDLE_NO_INSTALL: true
diff --git a/nixos/modules/flyingcircus/packages/sensu/Gemfile b/nixos/modules/flyingcircus/packages/sensu/Gemfile
index fb06aeb70b4d..debf42c0c5b0 100644
--- a/nixos/modules/flyingcircus/packages/sensu/Gemfile
+++ b/nixos/modules/flyingcircus/packages/sensu/Gemfile
@@ -1,6 +1,12 @@
 source 'https://rubygems.org'
 gem 'sensu', "0.22.1"
-#gem 'eventmachine', "1.0.7"
+gem 'sensu-plugins-disk-checks', "1.1.3"
+gem 'sensu-plugins-dns', "0.0.6"
+gem 'sensu-plugins-entropy-checks', "0.0.3"
+gem 'sensu-plugins-logs', "0.0.3"
 gem 'sensu-plugins-mailer', "0.1.2"
+gem 'sensu-plugins-network-checks', "0.1.4"
+gem 'sensu-plugins-postgres', "0.0.7"
 gem 'sensu-plugins-ssl', "0.0.6"
+gem 'sensu-plugins-supervisor', "0.0.3"
 gem 'sensu-plugins-systemd', :git => 'https://github.com/nyxcharon/sensu-plugins-systemd.git'
diff --git a/nixos/modules/flyingcircus/packages/sensu/Gemfile.lock b/nixos/modules/flyingcircus/packages/sensu/Gemfile.lock
index e67340c4b38d..b5173463e77c 100644
--- a/nixos/modules/flyingcircus/packages/sensu/Gemfile.lock
+++ b/nixos/modules/flyingcircus/packages/sensu/Gemfile.lock
@@ -9,6 +9,12 @@ GIT
 GEM
   remote: https://rubygems.org/
   specs:
+    activesupport (4.2.5)
+      i18n (~> 0.7)
+      json (~> 1.7, >= 1.7.7)
+      minitest (~> 5.1)
+      thread_safe (~> 0.3, >= 0.3.4)
+      tzinfo (~> 1.1)
     amq-protocol (1.9.2)
     amqp (1.5.0)
       amq-protocol (>= 1.9.2)
@@ -23,7 +29,10 @@ GEM
     childprocess (0.5.8)
       ffi (~> 1.0, >= 1.0.11)
     daemons (1.2.3)
-    domain_name (0.5.20160216)
+    dentaku (2.0.4)
+    dnsbl-client (1.0.2)
+    dnsruby (1.58.0)
+    domain_name (0.5.20160309)
       unf (>= 0.0.5, < 1.0.0)
     em-redis-unified (1.0.1)
       eventmachine (>= 0.12.10)
@@ -32,19 +41,28 @@ GEM
     erubis (2.7.0)
     eventmachine (1.0.9.1)
     ffi (1.9.10)
+    fileutils (0.7)
+      rmagick (>= 2.13.1)
     http-cookie (1.0.2)
       domain_name (~> 0.5)
     http_connection (1.4.4)
+    i18n (0.7.0)
     json (1.8.3)
+    libxml-ruby (2.8.0)
+    libxml-xmlrpc (0.1.5)
+      libxml-ruby (> 0.0.0)
     mail (2.6.3)
       mime-types (>= 1.16, < 3)
     mailgun-ruby (1.0.3)
       json (~> 1.8)
       rest-client (~> 1.6)
     mime-types (2.99.1)
+    minitest (5.8.4)
     mixlib-cli (1.5.0)
     multi_json (1.11.2)
+    net-ping (1.7.8)
     netrc (0.11.0)
+    pg (0.18.3)
     rack (1.6.4)
     rack-protection (1.5.3)
       rack
@@ -52,7 +70,9 @@ GEM
       http-cookie (>= 1.0.2, < 2.0)
       mime-types (>= 1.16, < 3.0)
       netrc (~> 0.7)
+    rmagick (2.15.4)
     ruby-dbus (0.11.0)
+    ruby-supervisor (0.0.2)
     sensu (0.22.1)
       async_sinatra (= 1.2.0)
       em-redis-unified (= 1.0.1)
@@ -80,15 +100,40 @@ GEM
     sensu-plugin (1.2.0)
       json
       mixlib-cli (>= 1.1.0)
+    sensu-plugins-disk-checks (1.1.3)
+      sensu-plugin (= 1.2.0)
+      sys-filesystem (= 1.1.5)
+    sensu-plugins-dns (0.0.6)
+      dnsruby (= 1.58.0)
+      sensu-plugin (= 1.2.0)
+    sensu-plugins-entropy-checks (0.0.3)
+      sensu-plugin (= 1.2.0)
+    sensu-plugins-logs (0.0.3)
+      fileutils (= 0.7)
+      sensu-plugin (= 1.2.0)
     sensu-plugins-mailer (0.1.2)
       aws (= 2.10.2)
       erubis (= 2.7.0)
       mail (= 2.6.3)
       mailgun-ruby (= 1.0.3)
       sensu-plugin (= 1.2.0)
+    sensu-plugins-network-checks (0.1.4)
+      activesupport (= 4.2.5)
+      dnsbl-client (= 1.0.2)
+      net-ping (= 1.7.8)
+      sensu-plugin (= 1.2.0)
+      whois (= 3.6.3)
+    sensu-plugins-postgres (0.0.7)
+      dentaku (= 2.0.4)
+      pg (= 0.18.3)
+      sensu-plugin (= 1.2.0)
     sensu-plugins-ssl (0.0.6)
       rest-client (= 1.8.0)
       sensu-plugin (= 1.2.0)
+    sensu-plugins-supervisor (0.0.3)
+      libxml-xmlrpc (= 0.1.5)
+      ruby-supervisor (= 0.0.2)
+      sensu-plugin (= 1.2.0)
     sensu-settings (3.3.0)
       multi_json
     sensu-spawn (1.7.0)
@@ -104,17 +149,24 @@ GEM
       rack (~> 1.4)
       rack-protection (~> 1.4)
       tilt (>= 1.3, < 3)
+    sys-filesystem (1.1.5)
+      ffi
     systemd-bindings (0.0.1.1)
       ruby-dbus (= 0.11.0)
     thin (1.6.3)
       daemons (~> 1.0, >= 1.0.9)
       eventmachine (~> 1.0)
       rack (~> 1.0)
+    thread_safe (0.3.5)
     tilt (2.0.2)
+    tzinfo (1.2.2)
+      thread_safe (~> 0.1)
     unf (0.1.4)
       unf_ext
     unf_ext (0.0.7.2)
     uuidtools (2.1.5)
+    whois (3.6.3)
+      activesupport (>= 3)
     xml-simple (1.1.5)
 
 PLATFORMS
@@ -122,8 +174,15 @@ PLATFORMS
 
 DEPENDENCIES
   sensu (= 0.22.1)
+  sensu-plugins-disk-checks (= 1.1.3)
+  sensu-plugins-dns (= 0.0.6)
+  sensu-plugins-entropy-checks (= 0.0.3)
+  sensu-plugins-logs (= 0.0.3)
   sensu-plugins-mailer (= 0.1.2)
+  sensu-plugins-network-checks (= 0.1.4)
+  sensu-plugins-postgres (= 0.0.7)
   sensu-plugins-ssl (= 0.0.6)
+  sensu-plugins-supervisor (= 0.0.3)
   sensu-plugins-systemd!
 
 BUNDLED WITH
diff --git a/nixos/modules/flyingcircus/packages/sensu/default.nix b/nixos/modules/flyingcircus/packages/sensu/default.nix
index f159dae2a00b..bd72d44bfd8a 100644
--- a/nixos/modules/flyingcircus/packages/sensu/default.nix
+++ b/nixos/modules/flyingcircus/packages/sensu/default.nix
@@ -1,6 +1,6 @@
-{ lib, bundlerEnv, ruby_2_0, pkgs }:
+{ lib, bundlerEnv, ruby_2_0, pkgs, which, defaultGemConfig, zlib, libxml2, graphicsmagick, pkgconfig, imagemagickBig }:
 
-  bundlerEnv {
+bundlerEnv {
   name = "sensu-0.22.1";
 
   ruby = ruby_2_0;
@@ -9,6 +9,18 @@
   lockfile = ./Gemfile.lock;
   gemset = ./gemset.nix;
 
+  gemConfig = defaultGemConfig // {
+    libxml-ruby = attrs: {
+      buildInputs = [ zlib ];
+      preInstall = ''
+        bundle config build.libxml-ruby "--use-system-libraries --with-xml2-lib=${libxml2}/lib --with-xml2-include=${libxml2}/include/libxml2"
+      '';
+    };
+    rmagick = attrs: {
+      buildInputs = [ which graphicsmagick pkgconfig imagemagickBig ];
+    };
+  };
+
   meta = with lib; {
     description = "A monitoring framework that aims to be simple, malleable, and scalable";
     homepage    = http://sensuapp.org/;
diff --git a/nixos/modules/flyingcircus/packages/sensu/gemset.nix b/nixos/modules/flyingcircus/packages/sensu/gemset.nix
index 16c7e25ffd1d..e5212eefb2ac 100644
--- a/nixos/modules/flyingcircus/packages/sensu/gemset.nix
+++ b/nixos/modules/flyingcircus/packages/sensu/gemset.nix
@@ -1,11 +1,19 @@
 {
   xml-simple = {
-    version = "1.1.5";
     source = {
-      type = "gem";
       remotes = ["https://rubygems.org"];
       sha256 = "0xlqplda3fix5pcykzsyzwgnbamb3qrqkgbrhhfz2a2fxhrkvhw8";
+      type = "gem";
     };
+    version = "1.1.5";
+  };
+  whois = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1ckr4w1gba1m1yabl2piy7y9wy3hc0gzdxnqkr74ffk5xqbn0k49";
+      type = "gem";
+    };
+    version = "3.6.3";
   };
   uuidtools = {
     source = {
@@ -15,20 +23,28 @@
     version = "2.1.5";
   };
   unf_ext = {
-    version = "0.0.7.2";
     source = {
-      type = "gem";
       remotes = ["https://rubygems.org"];
       sha256 = "04d13bp6lyg695x94whjwsmzc2ms72d94vx861nx1y40k3817yp8";
+      type = "gem";
     };
+    version = "0.0.7.2";
   };
   unf = {
-    version = "0.1.4";
     source = {
-      type = "gem";
       remotes = ["https://rubygems.org"];
       sha256 = "0bh2cf73i2ffh4fcpdn9ir4mhq8zi50ik0zqa1braahzadx536a9";
+      type = "gem";
+    };
+    version = "0.1.4";
+  };
+  tzinfo = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1c01p3kg6xvy1cgjnzdfq45fggbwish8krd0h864jvbpybyx7cgx";
+      type = "gem";
     };
+    version = "1.2.2";
   };
   tilt = {
     source = {
@@ -37,6 +53,14 @@
     };
     version = "2.0.2";
   };
+  thread_safe = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1hq46wqsyylx5afkp6jmcihdpv4ynzzq9ygb6z2pb1cbz5js0gcr";
+      type = "gem";
+    };
+    version = "0.3.5";
+  };
   thin = {
     dependencies = ["daemons" "eventmachine" "rack"];
     source = {
@@ -46,12 +70,20 @@
     version = "1.6.3";
   };
   systemd-bindings = {
-    version = "0.0.1.1";
     source = {
-      type = "gem";
       remotes = ["https://rubygems.org"];
       sha256 = "1bprj8njmzbshjmrabra3djhw6737hn9mm0n8sxb7wv1znpr7lds";
+      type = "gem";
     };
+    version = "0.0.1.1";
+  };
+  sys-filesystem = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "08zi702aq7cgm3wmmai2f18ph30yvincnlk1crza8axrjvf7fr25";
+      type = "gem";
+    };
+    version = "1.1.5";
   };
   sinatra = {
     dependencies = ["rack" "rack-protection" "tilt"];
@@ -85,29 +117,85 @@
     };
     version = "3.3.0";
   };
+  sensu-plugins-supervisor = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1idds9x01ccxldzi00xz5nx3jizdn3ywm1ijwmw2yb6zb171k0zi";
+      type = "gem";
+    };
+    version = "0.0.3";
+  };
   sensu-plugins-ssl = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "15md1czbvpw1d63x91k1x4rwhsgd88shmx0pv8083bywl2c87yqq";
+      type = "gem";
+    };
     version = "0.0.6";
+  };
+  sensu-plugins-postgres = {
     source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1xh2gzpacmzrzxj7ibczdrzgf3hdja0yl5cskfqypiq007d48gr9";
       type = "gem";
+    };
+    version = "0.0.7";
+  };
+  sensu-plugins-network-checks = {
+    source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "15md1czbvpw1d63x91k1x4rwhsgd88shmx0pv8083bywl2c87yqq";
+      sha256 = "1n474lg1fdjd9908dfwdhs1d18rj2g11fqf1sp761addg3rlh0wx";
+      type = "gem";
     };
+    version = "0.1.4";
   };
   sensu-plugins-mailer = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0ysqwssa5jfn1wgsn9pmqiy85swkmk87xki4i7q3w260rl138bf9";
+      type = "gem";
+    };
     version = "0.1.2";
+  };
+  sensu-plugins-logs = {
+    version = "0.0.3";
     source = {
       type = "gem";
       remotes = ["https://rubygems.org"];
-      sha256 = "0ysqwssa5jfn1wgsn9pmqiy85swkmk87xki4i7q3w260rl138bf9";
+      sha256 = "17vk6c3nr3f5cjdwdcm5a6547s5xy32w5kkdzzy2zvafwxgb6dh9";
     };
   };
-  sensu-plugin = {
-    version = "1.2.0";
+  sensu-plugins-entropy-checks = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1sk9hkwzhx8vy0jy4gq9igadixbjzw3fvskskl29xcs92cqk1j32";
+      type = "gem";
+    };
+    version = "0.0.3";
+  };
+  sensu-plugins-dns = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0267cr8lxim2cypqn3dbjz8r5kzbzadbkssx790z1ssncjgl8qa9";
+      type = "gem";
+    };
+    version = "0.0.6";
+  };
+  sensu-plugins-disk-checks = {
     source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0d2qcn2ffirvnrnpw98kll412jy7plhg5x2kkpky79a8nx8bbnp5";
       type = "gem";
+    };
+    version = "1.1.3";
+  };
+  sensu-plugin = {
+    source = {
       remotes = ["https://rubygems.org"];
       sha256 = "1k8mkkwb70z2j5lq457y7lsh5hr8gzd53sjbavpqpfgy6g4bxrg8";
+      type = "gem";
     };
+    version = "1.2.0";
   };
   sensu-logger = {
     dependencies = ["eventmachine" "multi_json"];
@@ -141,21 +229,37 @@
     };
     version = "0.22.1";
   };
+  ruby-supervisor = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "07g0030sb9psrnz3b8axyjrcgwrmd38p0m05nq24bvrlvav4vkc0";
+      type = "gem";
+    };
+    version = "0.0.2";
+  };
   ruby-dbus = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1ga8q959i8j8iljnw9hgxnjlqz1q0f95p9r3hyx6r5fl657qbx8z";
+      type = "gem";
+    };
     version = "0.11.0";
+  };
+  rmagick = {
+    version = "2.15.4";
     source = {
       type = "gem";
       remotes = ["https://rubygems.org"];
-      sha256 = "1ga8q959i8j8iljnw9hgxnjlqz1q0f95p9r3hyx6r5fl657qbx8z";
+      sha256 = "11p3w5rjqb1js74y2d5wlwqny8l0qb5ld1l5q5izs3v3q8sndnv9";
     };
   };
   rest-client = {
-    version = "1.8.0";
     source = {
-      type = "gem";
       remotes = ["https://rubygems.org"];
       sha256 = "1m8z0c4yf6w47iqz6j2p7x1ip4qnnzvhdph9d5fgx081cvjly3p7";
+      type = "gem";
     };
+    version = "1.8.0";
   };
   rack-protection = {
     dependencies = ["rack"];
@@ -172,13 +276,29 @@
     };
     version = "1.6.4";
   };
-  netrc = {
-    version = "0.11.0";
+  pg = {
     source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "00g33hdixgync6gp4mn0g0kjz5qygshi47xw58kdpd9n5lzdpg8c";
       type = "gem";
+    };
+    version = "0.18.3";
+  };
+  netrc = {
+    source = {
       remotes = ["https://rubygems.org"];
       sha256 = "0gzfmcywp1da8nzfqsql2zqi648mfnx6qwkig3cv36n9m0yy676y";
+      type = "gem";
+    };
+    version = "0.11.0";
+  };
+  net-ping = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "19p3d39109xvbr4dcjs3g3zliazhc1k3iiw69mgb1w204hc7wkih";
+      type = "gem";
     };
+    version = "1.7.8";
   };
   multi_json = {
     source = {
@@ -188,59 +308,99 @@
     version = "1.11.2";
   };
   mixlib-cli = {
-    version = "1.5.0";
     source = {
-      type = "gem";
       remotes = ["https://rubygems.org"];
       sha256 = "0im6jngj76azrz0nv69hgpy1af4smcgpfvmmwh5iwsqwa46zx0k0";
+      type = "gem";
     };
+    version = "1.5.0";
   };
-  mime-types = {
-    version = "2.99.1";
+  minitest = {
     source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "05nlp0w2mfns9pd9ypfbz6zw0r9smlv1m5i4pbpijizm7v3kxmra";
       type = "gem";
+    };
+    version = "5.8.4";
+  };
+  mime-types = {
+    source = {
       remotes = ["https://rubygems.org"];
       sha256 = "0lwxaah0kafigggdpp1hgswffsdsyy7y9cwhsfaw5irqx21823ip";
+      type = "gem";
     };
+    version = "2.99.1";
   };
   mailgun-ruby = {
-    version = "1.0.3";
     source = {
-      type = "gem";
       remotes = ["https://rubygems.org"];
       sha256 = "1aqa0ispfn27g20s8s517cykghycxps0bydqargx7687w6d320yb";
+      type = "gem";
     };
+    version = "1.0.3";
   };
   mail = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1nbg60h3cpnys45h7zydxwrl200p7ksvmrbxnwwbpaaf9vnf3znp";
+      type = "gem";
+    };
     version = "2.6.3";
+  };
+  libxml-xmlrpc = {
     source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0xqp6j529aa2ygp8xrlz9a0pnh64x458jr4pywqanfw7i64a3qdb";
       type = "gem";
+    };
+    version = "0.1.5";
+  };
+  libxml-ruby = {
+    source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1nbg60h3cpnys45h7zydxwrl200p7ksvmrbxnwwbpaaf9vnf3znp";
+      sha256 = "1dhjqp4r9vkdp00l6h1cj8qfndzxlhlxk6b9g0w4v55gz857ilhb";
+      type = "gem";
     };
+    version = "2.8.0";
   };
   json = {
-    version = "1.8.3";
     source = {
-      type = "gem";
       remotes = ["https://rubygems.org"];
       sha256 = "1nsby6ry8l9xg3yw4adlhk2pnc7i0h0rznvcss4vk3v74qg0k8lc";
+      type = "gem";
     };
+    version = "1.8.3";
   };
-  http_connection = {
-    version = "1.4.4";
+  i18n = {
     source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1i5z1ykl8zhszsxcs8mzl8d0dxgs3ylz8qlzrw74jb0gplkx6758";
       type = "gem";
+    };
+    version = "0.7.0";
+  };
+  http_connection = {
+    source = {
       remotes = ["https://rubygems.org"];
       sha256 = "0gj3imp4yyys5x2awym1nwy5qandmmpsjpf66m76d0gxfd4zznk9";
+      type = "gem";
     };
+    version = "1.4.4";
   };
   http-cookie = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0cz2fdkngs3jc5w32a6xcl511hy03a7zdiy988jk1sf3bf5v3hdw";
+      type = "gem";
+    };
     version = "1.0.2";
+  };
+  fileutils = {
+    version = "0.7";
     source = {
       type = "gem";
       remotes = ["https://rubygems.org"];
-      sha256 = "0cz2fdkngs3jc5w32a6xcl511hy03a7zdiy988jk1sf3bf5v3hdw";
+      sha256 = "046m22flkcwpfzm2g60mh3wax114z8l4hhp4sh4sn1ci7zm9xayz";
     };
   };
   ffi = {
@@ -259,12 +419,12 @@
     version = "1.0.9.1";
   };
   erubis = {
-    version = "2.7.0";
     source = {
-      type = "gem";
       remotes = ["https://rubygems.org"];
       sha256 = "1fj827xqjs91yqsydf0zmfyw9p4l2jz5yikg3mppz6d7fi8kyrb3";
+      type = "gem";
     };
+    version = "2.7.0";
   };
   em-worker = {
     dependencies = ["eventmachine"];
@@ -283,12 +443,36 @@
     version = "1.0.1";
   };
   domain_name = {
-    version = "0.5.20160216";
     source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1jivpzsjm37fllqskb0ndl6y78jhprg30g1402cz4xn03lfq1msi";
       type = "gem";
+    };
+    version = "0.5.20160309";
+  };
+  dnsruby = {
+    source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0kwc0ddy28xjbrwzvcljxc6kxpyizdyj6788l82pli6ba2ihv26r";
+      sha256 = "0vf1940vxh3f387b1albb7r90zxrybaiw8094hf5z4zxc97ys7dj";
+      type = "gem";
     };
+    version = "1.58.0";
+  };
+  dnsbl-client = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1357r0y8xfnay05l9h26rrcqrjlnz0hy421g18pfrwm1psf3pp04";
+      type = "gem";
+    };
+    version = "1.0.2";
+  };
+  dentaku = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "18ga010bbhsgc876vf6z6swfnk2mgj30y96rcd4yafvmwnj5djgz";
+      type = "gem";
+    };
+    version = "2.0.4";
   };
   daemons = {
     source = {
@@ -306,12 +490,12 @@
     version = "0.5.8";
   };
   aws = {
-    version = "2.10.2";
     source = {
-      type = "gem";
       remotes = ["https://rubygems.org"];
       sha256 = "0fmlilz3gxml4frf5q0hnvrw9xfr7zhwfmac3f5k63czdf5qdzrc";
+      type = "gem";
     };
+    version = "2.10.2";
   };
   async_sinatra = {
     dependencies = ["rack" "sinatra"];
@@ -336,14 +520,22 @@
     };
     version = "1.9.2";
   };
+  activesupport = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1w2znchjbgzj3sgp0581q15rikcj1cji80ki2ky8fwdnjxlh54mb";
+      type = "gem";
+    };
+    version = "4.2.5";
+  };
   sensu-plugins-systemd = {
-    version = "0.0.1";
     source = {
-      type = "git";
-      url = "https://github.com/nyxcharon/sensu-plugins-systemd.git";
+      fetchSubmodules = false;
       rev = "be972959c5f6cdc989b1122db72a4b10a1ecce77";
       sha256 = "123fnj9yiwbzxax9c14zy5iwc3qaldn5nqibs9k0nysr9zwkygpa";
-      fetchSubmodules = false;
+      type = "git";
+      url = "https://github.com/nyxcharon/sensu-plugins-systemd.git";
     };
+    version = "0.0.1";
   };
 }
\ No newline at end of file
diff --git a/nixos/modules/flyingcircus/packages/sensu/update.sh b/nixos/modules/flyingcircus/packages/sensu/update.sh
index 54b6b37be29f..6a12c9f706b5 100755
--- a/nixos/modules/flyingcircus/packages/sensu/update.sh
+++ b/nixos/modules/flyingcircus/packages/sensu/update.sh
@@ -1,4 +1,5 @@
 #!/bin/sh
 rm -f Gemfile.lock
-nix-shell -p bundler -p openssl --command "bundler package --path /tmp/vendor/bundle"
+rm -rf /tmp/bundix
+nix-shell -p bundler -p openssl --command "bundler package --no-install --path /tmp/bundix/bundle"
 nix-shell -p bundix --command bundix
diff --git a/nixos/modules/flyingcircus/services/sensu/client.nix b/nixos/modules/flyingcircus/services/sensu/client.nix
index fe30168bdf3f..7861d7d7e672 100644
--- a/nixos/modules/flyingcircus/services/sensu/client.nix
+++ b/nixos/modules/flyingcircus/services/sensu/client.nix
@@ -131,7 +131,7 @@ in {
 
     systemd.services.sensu-client = {
       wantedBy = [ "multi-user.target" ];
-      path = [ pkgs.sensu pkgs.sensu_plugins pkgs.nagiosPluginsOfficial pkgs.bash pkgs.lm_sensors ];
+      path = [ pkgs.sensu pkgs.nagiosPluginsOfficial pkgs.bash pkgs.lm_sensors ];
       serviceConfig = {
         User = "sensuclient";
         ExecStart = "${sensu}/bin/sensu-client -L warn  -c ${client_json} ${local_sensu_configuration}";
@@ -182,6 +182,18 @@ in {
         notification = "SystemD has failed units";
         command = "check-failed-units.rb";
       };
+      disk_usage = {
+        notification = "Disk usage too high";
+        command = "check-disk-usage.rb";
+      };
+      entropy = {
+        notification = "Too little entropy available";
+        command = "check-entropy.rb -w 120 -c 60";
+      };
+      local_resolver = {
+        notification = "Local resolver not functional";
+        command = "check-dns.rb -d ${config.networking.hostName}.gocept.net";
+      };
     };
 
   };
