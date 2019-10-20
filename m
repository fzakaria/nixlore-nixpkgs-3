From: "Norbert Melzer" <nmelzer@nobbz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] add gleam
Date: Sun, 20 Oct 2019 09:26:27 +0000
Message-ID: <71432.patch.e24e87eeea7a@nixpkgs.nixlore.dev>
In-Reply-To: <71432@nixpkgs.nixlore.dev>
References: <71432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71432/commits/e24e87eeea7aec3e0790df76cd314abc23121ca5
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gleam/default.nix | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix              |  3 +++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/compilers/gleam/default.nix

diff --git a/pkgs/development/compilers/gleam/default.nix b/pkgs/development/compilers/gleam/default.nix
new file mode 100644
index 000000000000..3ead6a066150
--- /dev/null
+++ b/pkgs/development/compilers/gleam/default.nix
@@ -0,0 +1,15 @@
+{ pkgs, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "gleam";
+  version = "0.4.1";
+
+  src = "${fetchFromGitHub {
+    owner = "lpil";
+    repo = "gleam";
+    rev = "v${version}";
+    sha256 = "0d341aqgvnx5881wbwlb7r5l5ybfw69cq7jv25f1wac2cfhzl4xh";
+  }}/gleam";
+
+  cargoSha256 = "06dr5p5qin48d9bjai6l46xg14hvhzlwk7fykbjdv7il9z5lpc8v";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38b8b521248e..35fe9e50b3b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7904,6 +7904,9 @@ in
 
   gtk-server = callPackage ../development/interpreters/gtk-server {};
 
+  # Gleam
+  gleam = callPackage ../development/compilers/gleam {};
+
   # Haskell and GHC
 
   haskell = callPackage ./haskell-packages.nix { };
