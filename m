From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riemann-dash: remove
Date: Tue, 15 Dec 2026 06:03:30 +0000
Message-ID: <602646.patch.97ff9d42c4f8@nixpkgs.nixlore.dev>
In-Reply-To: <602646@nixpkgs.nixlore.dev>
References: <602646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602646/commits/97ff9d42c4f8b6720187e580c36e71820450a196
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: #351833
Assisted-by: Antigravity (Gemini 4 Neon)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   3 +
 .../services/monitoring/riemann-dash.nix      |  84 ----------
 pkgs/by-name/ri/riemann-dash/Gemfile          |   3 -
 pkgs/by-name/ri/riemann-dash/Gemfile.lock     |  58 -------
 pkgs/by-name/ri/riemann-dash/gemset.nix       | 151 ------------------
 pkgs/by-name/ri/riemann-dash/package.nix      |  23 ---
 pkgs/top-level/aliases.nix                    |   1 +
 9 files changed, 6 insertions(+), 320 deletions(-)
 delete mode 100644 nixos/modules/services/monitoring/riemann-dash.nix
 delete mode 100644 pkgs/by-name/ri/riemann-dash/Gemfile
 delete mode 100644 pkgs/by-name/ri/riemann-dash/Gemfile.lock
 delete mode 100644 pkgs/by-name/ri/riemann-dash/gemset.nix
 delete mode 100644 pkgs/by-name/ri/riemann-dash/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2e9df80a8153..88ea34aae2b0 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -36,6 +36,8 @@
 
 - The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
 
+- The `services.riemann-dash` module and the `riemann-dash` package have been removed because the package was broken and has had no tagged upstream release since 2017.
+
 - The `hardware.xpad-noone` module and `linuxPackages.xpad-noone` package have been removed because upstream discontinued `xpad-noone` after `xone` stopped blacklisting the in-tree `xpad` driver. [`hardware.xone`](#opt-hardware.xone.enable) now uses the in-tree `xpad` driver instead.
 
 - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c36cb3d74a38..acb188663f12 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1137,7 +1137,6 @@
   ./services/monitoring/prometheus/sachet.nix
   ./services/monitoring/prometheus/xmpp-alerts.nix
   ./services/monitoring/pyroscope.nix
-  ./services/monitoring/riemann-dash.nix
   ./services/monitoring/riemann-tools.nix
   ./services/monitoring/riemann.nix
   ./services/monitoring/rustdesk-server.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 9a485f3f6b9d..2ee095a24598 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -634,6 +634,9 @@ in
     (mkRemovedOptionModule [ "hardware" "xpad-noone" ] ''
       hardware.xpad-noone has been removed together with linuxPackages.xpad-noone because upstream discontinued xpad-noone after xone stopped blacklisting the in-tree xpad driver.
     '')
+    (mkRemovedOptionModule [ "services" "riemann-dash" ] ''
+      services.riemann-dash has been removed together with pkgs.riemann-dash.
+    '')
     # Do NOT add any option renames here, see top of the file
   ];
 }
diff --git a/nixos/modules/services/monitoring/riemann-dash.nix b/nixos/modules/services/monitoring/riemann-dash.nix
deleted file mode 100644
index 1a713ab7e72f..000000000000
--- a/nixos/modules/services/monitoring/riemann-dash.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-let
-
-  cfg = config.services.riemann-dash;
-
-  conf = pkgs.writeText "config.rb" ''
-    riemann_base = "${cfg.dataDir}"
-    config.store[:ws_config] = "#{riemann_base}/config/config.json"
-    ${cfg.config}
-  '';
-
-  launcher = pkgs.writeScriptBin "riemann-dash" ''
-    #!/bin/sh
-    exec ${pkgs.riemann-dash}/bin/riemann-dash ${conf}
-  '';
-
-in
-{
-
-  options = {
-
-    services.riemann-dash = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Enable the riemann-dash dashboard daemon.
-        '';
-      };
-      config = lib.mkOption {
-        type = lib.types.lines;
-        description = ''
-          Contents added to the end of the riemann-dash configuration file.
-        '';
-      };
-      dataDir = lib.mkOption {
-        type = lib.types.str;
-        default = "/var/riemann-dash";
-        description = ''
-          Location of the riemann-base dir. The dashboard configuration file is
-          is stored to this directory. The directory is created automatically on
-          service start, and owner is set to the riemanndash user.
-        '';
-      };
-    };
-
-  };
-
-  config = lib.mkIf cfg.enable {
-
-    users.groups.riemanndash.gid = config.ids.gids.riemanndash;
-
-    users.users.riemanndash = {
-      description = "riemann-dash daemon user";
-      uid = config.ids.uids.riemanndash;
-      group = "riemanndash";
-    };
-
-    systemd.tmpfiles.settings."10-riemanndash".${cfg.dataDir}.d = {
-      user = "riemanndash";
-      group = "riemanndash";
-    };
-
-    systemd.services.riemann-dash = {
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "riemann.service" ];
-      after = [ "riemann.service" ];
-      preStart = ''
-        mkdir -p '${cfg.dataDir}/config'
-      '';
-      serviceConfig = {
-        User = "riemanndash";
-        ExecStart = "${launcher}/bin/riemann-dash";
-      };
-    };
-
-  };
-
-}
diff --git a/pkgs/by-name/ri/riemann-dash/Gemfile b/pkgs/by-name/ri/riemann-dash/Gemfile
deleted file mode 100644
index 9abae119ca87..000000000000
--- a/pkgs/by-name/ri/riemann-dash/Gemfile
+++ /dev/null
@@ -1,3 +0,0 @@
-source 'https://rubygems.org'
-
-gem "riemann-dash", "0.2.14"
diff --git a/pkgs/by-name/ri/riemann-dash/Gemfile.lock b/pkgs/by-name/ri/riemann-dash/Gemfile.lock
deleted file mode 100644
index 51c45911462e..000000000000
--- a/pkgs/by-name/ri/riemann-dash/Gemfile.lock
+++ /dev/null
@@ -1,58 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    erubis (2.7.0)
-    ffi (1.17.1)
-    ffi (1.17.1-aarch64-linux-gnu)
-    ffi (1.17.1-aarch64-linux-musl)
-    ffi (1.17.1-arm-linux-gnu)
-    ffi (1.17.1-arm-linux-musl)
-    ffi (1.17.1-arm64-darwin)
-    ffi (1.17.1-x86-linux-gnu)
-    ffi (1.17.1-x86-linux-musl)
-    ffi (1.17.1-x86_64-darwin)
-    ffi (1.17.1-x86_64-linux-gnu)
-    ffi (1.17.1-x86_64-linux-musl)
-    multi_json (1.3.6)
-    rack (1.6.13)
-    rack-protection (1.5.5)
-      rack
-    rb-fsevent (0.11.2)
-    rb-inotify (0.11.1)
-      ffi (~> 1.0)
-    riemann-dash (0.2.14)
-      erubis (>= 2.7.0)
-      multi_json (= 1.3.6)
-      sass (>= 3.1.14)
-      sinatra (~> 1.4.5)
-      webrick (~> 1.3.1)
-    sass (3.7.4)
-      sass-listen (~> 4.0.0)
-    sass-listen (4.0.0)
-      rb-fsevent (~> 0.9, >= 0.9.4)
-      rb-inotify (~> 0.9, >= 0.9.7)
-    sinatra (1.4.8)
-      rack (~> 1.5)
-      rack-protection (~> 1.4)
-      tilt (>= 1.3, < 3)
-    tilt (2.6.0)
-    webrick (1.3.1)
-
-PLATFORMS
-  aarch64-linux-gnu
-  aarch64-linux-musl
-  arm-linux-gnu
-  arm-linux-musl
-  arm64-darwin
-  ruby
-  x86-linux-gnu
-  x86-linux-musl
-  x86_64-darwin
-  x86_64-linux-gnu
-  x86_64-linux-musl
-
-DEPENDENCIES
-  riemann-dash (= 0.2.14)
-
-BUNDLED WITH
-   2.6.2
diff --git a/pkgs/by-name/ri/riemann-dash/gemset.nix b/pkgs/by-name/ri/riemann-dash/gemset.nix
deleted file mode 100644
index 65246bba7ef2..000000000000
--- a/pkgs/by-name/ri/riemann-dash/gemset.nix
+++ /dev/null
@@ -1,151 +0,0 @@
-{
-  erubis = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1fj827xqjs91yqsydf0zmfyw9p4l2jz5yikg3mppz6d7fi8kyrb3";
-      type = "gem";
-    };
-    version = "2.7.0";
-  };
-  ffi = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0fgwn1grxf4zxmyqmb9i4z2hr111585n9jnk17y6y7hhs7dv1xi6";
-      type = "gem";
-    };
-    version = "1.17.1";
-  };
-  multi_json = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0q2zjfvd2ibds9g9nzf2p1b47fc1wqliwfywv5pw85w15lmy91yr";
-      type = "gem";
-    };
-    version = "1.3.6";
-  };
-  rack = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0wr1f3g9rc9i8svfxa9cijajl1661d817s56b2w7rd572zwn0zi0";
-      type = "gem";
-    };
-    version = "1.6.13";
-  };
-  rack-protection = {
-    dependencies = [ "rack" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0my0wlw4a5l3hs79jkx2xzv7djhajgf8d28k8ai1ddlnxxb0v7ss";
-      type = "gem";
-    };
-    version = "1.5.5";
-  };
-  rb-fsevent = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1zmf31rnpm8553lqwibvv3kkx0v7majm1f341xbxc0bk5sbhp423";
-      type = "gem";
-    };
-    version = "0.11.2";
-  };
-  rb-inotify = {
-    dependencies = [ "ffi" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0vmy8xgahixcz6hzwy4zdcyn2y6d6ri8dqv5xccgzc1r292019x0";
-      type = "gem";
-    };
-    version = "0.11.1";
-  };
-  riemann-dash = {
-    dependencies = [
-      "erubis"
-      "multi_json"
-      "sass"
-      "sinatra"
-      "webrick"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1h366knb1vx5l4a46ppfr2sb467bb4m448fh8q2al0ixw7wqncvr";
-      type = "gem";
-    };
-    version = "0.2.14";
-  };
-  sass = {
-    dependencies = [ "sass-listen" ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0p95lhs0jza5l7hqci1isflxakz83xkj97lkvxl919is0lwhv2w0";
-      type = "gem";
-    };
-    version = "3.7.4";
-  };
-  sass-listen = {
-    dependencies = [
-      "rb-fsevent"
-      "rb-inotify"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0xw3q46cmahkgyldid5hwyiwacp590zj2vmswlll68ryvmvcp7df";
-      type = "gem";
-    };
-    version = "4.0.0";
-  };
-  sinatra = {
-    dependencies = [
-      "rack"
-      "rack-protection"
-      "tilt"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0byxzl7rx3ki0xd7aiv1x8mbah7hzd8f81l65nq8857kmgzj1jqq";
-      type = "gem";
-    };
-    version = "1.4.8";
-  };
-  tilt = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0szpapi229v3scrvw1pgy0vpjm7z3qlf58m1198kxn70cs278g96";
-      type = "gem";
-    };
-    version = "2.6.0";
-  };
-  webrick = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0s42mxihcl2bx0h9q0v2syl70qndydfkl39a06h9il17p895ya8g";
-      type = "gem";
-    };
-    version = "1.3.1";
-  };
-}
diff --git a/pkgs/by-name/ri/riemann-dash/package.nix b/pkgs/by-name/ri/riemann-dash/package.nix
deleted file mode 100644
index 9e12ed1e12ac..000000000000
--- a/pkgs/by-name/ri/riemann-dash/package.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  bundlerApp,
-  lib,
-  bundlerUpdateScript,
-}:
-
-bundlerApp {
-  pname = "riemann-dash";
-  gemdir = ./.;
-  exes = [ "riemann-dash" ];
-
-  passthru.updateScript = bundlerUpdateScript "riemann-dash";
-
-  meta = {
-    description = "JavaScript, websockets-powered dashboard for Riemann";
-    homepage = "https://github.com/riemann/riemann-dash";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      nicknovitski
-    ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 728d84562df5..006a44e557d6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2550,6 +2550,7 @@ mapAliases {
   rewind-ai = throw "'rewind-ai' has been removed due to lack of maintenance upstream"; # Added 2025-08-03
   rfc-bibtex = throw "'rfc-bibtex' has been removed due to lack of maintenance upstream"; # Added 2026-12-27
   rHttp = rhttp; # Added 2026-07-05
+  riemann-dash = throw "'riemann-dash' has been removed as it was broken and has had no tagged upstream release since 2017"; # Added 2026-12-30
   rigsofrods = throw "'rigsofrods' has been renamed to/replaced by 'rigsofrods-bin'"; # Converted to throw 2025-10-27
   rili = throw "'rili' has been dropped in favor of its maintained fork 'li-ri'"; # Added 2026-01-03
   riot-redis = throw "'riot-redis' has been removed in favor of its successor 'riotx'"; # Added 2026-06-07
