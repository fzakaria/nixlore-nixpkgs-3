From: "TheSola10" <thesola10@bobile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] boxfort-unstable: init at verison 2019-09-19
Date: Mon, 07 Oct 2019 11:13:35 +0000
Message-ID: <70609.patch.5c35ad24ff46@nixpkgs.nixlore.dev>
In-Reply-To: <70609@nixpkgs.nixlore.dev>
References: <70609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70609/commits/5c35ad24ff466ff6b6ca41ac2497475fbd993699
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/boxfort/default.nix | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/libraries/boxfort/default.nix

diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
new file mode 100644
index 000000000000..e47e15a9718c
--- /dev/null
+++ b/pkgs/development/libraries/boxfort/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, coreutils, fetchFromGitHub, cmake, meson, ninja, pkg-config, python3, git }:
+
+stdenv.mkDerivation rec {
+  pname = "boxfort-unstable";
+  version = "2019-09-19";
+
+  src = fetchFromGitHub
+    { owner = "Snaipe";
+      repo  = "BoxFort";
+      rev   = "38fe63046fbabcae34ebc2ee9867d990ac28c4c5";
+      sha256 = "03zy982d1frpk9fr4hbp1ql1ah06s0v6dy7a56d1zl3jjjljhrhn";
+    };
+
+  buildInputs =
+    [ coreutils
+      python3
+    ];
+
+  nativeBuildInputs =
+    [ meson
+      ninja
+      cmake
+      pkg-config
+      git
+    ];
+
+  prePatch = ''
+    patchShebangs ci/isdir.py
+  '';
+
+  meta = with stdenv.lib;
+    { description = "Convenient & cross-platform sandboxing C library";
+      homepage    = "https://github.com/Snaipe/BoxFort";
+      license     = licenses.mit;
+      platforms   = platforms.all;
+      maintainers = with maintainers; [ thesola10 ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67a338e5a793..7da14d4da980 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -797,6 +797,8 @@ in
 
   crumbs = callPackage ../applications/misc/crumbs { };
 
+  boxfort = callPackage ../development/libraries/boxfort { };
+
   crc32c = callPackage ../development/libraries/crc32c { };
 
   cue = callPackage ../development/tools/cue { };
