From: =?utf-8?q?Marc_Busqu=C3=A9?= <marc@lamarciana.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bundler_2: init at version 2.1.3
Date: Wed, 08 Jan 2020 17:09:03 +0000
Message-ID: <77328.patch.bf01b0ae4035@nixpkgs.nixlore.dev>
In-Reply-To: <77328@nixpkgs.nixlore.dev>
References: <77328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77328/commits/bf01b0ae4035d21d04843e12868f71cf8e928e46
X-GitHub-Login: waiting-for-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes possible for bundix to work with Gemfile files generated with
bundler 2 through an overlay: `bundix.override(bundler: bundler_2)`
---
 pkgs/development/ruby-modules/bundler_2/default.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix                     | 1 +
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/development/ruby-modules/bundler_2/default.nix

diff --git a/pkgs/development/ruby-modules/bundler_2/default.nix b/pkgs/development/ruby-modules/bundler_2/default.nix
new file mode 100644
index 000000000000..f06634b331dc
--- /dev/null
+++ b/pkgs/development/ruby-modules/bundler_2/default.nix
@@ -0,0 +1,9 @@
+{ buildRubyGem, ruby }:
+
+buildRubyGem rec {
+  inherit ruby;
+  name = "${gemName}-${version}";
+  gemName = "bundler";
+  version = "2.1.3";
+  source.sha256 = "1lp5l2n4npd4hbgwgvib5a7l31jclg9qw55fl7nh650jhmb9m6lv";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18132524fba5..10a933ee5489 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9377,6 +9377,7 @@ in
   defaultGemConfig = callPackage ../development/ruby-modules/gem-config { };
   bundix = callPackage ../development/ruby-modules/bundix { };
   bundler = callPackage ../development/ruby-modules/bundler { };
+  bundler_2 = callPackage ../development/ruby-modules/bundler_2 { };
   bundlerEnv = callPackage ../development/ruby-modules/bundler-env { };
   bundlerApp = callPackage ../development/ruby-modules/bundler-app { };
   bundlerUpdateScript = callPackage ../development/ruby-modules/bundler-update-script { };
