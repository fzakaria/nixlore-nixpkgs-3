From: "Gleb Peregud" <gleber.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] Move registrySnapshot into it's own file for easier automation.
Date: Sat, 12 Dec 2015 13:16:22 +0000
Message-ID: <11651.patch.2a7e77cac549@nixpkgs.nixlore.dev>
In-Reply-To: <11651@nixpkgs.nixlore.dev>
References: <11651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11651/commits/2a7e77cac5497450eaf1712d906a2ac0a15c2d9b
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/erlang-modules/build-hex.nix        | 7 +------
 pkgs/development/erlang-modules/registrySnapshot.nix | 8 ++++++++
 2 files changed, 9 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/erlang-modules/registrySnapshot.nix

diff --git a/pkgs/development/erlang-modules/build-hex.nix b/pkgs/development/erlang-modules/build-hex.nix
index 6a1f4172bbd3..6fd8983d4117 100644
--- a/pkgs/development/erlang-modules/build-hex.nix
+++ b/pkgs/development/erlang-modules/build-hex.nix
@@ -16,12 +16,7 @@ stdenv.mkDerivation (attrs // {
   buildInputs = buildInputs ++ [ erlang rebar3 openssl libyaml ];
 
   postPatch = let
-    registrySnapshot = fetchFromGitHub {
-      owner = "gleber";
-      repo = "hex-pm-registry-snapshots";
-      rev = "48147b0";
-      sha256 = "0ibfnhrhbka4n6wkhs99fpy3sjab54ip37jgvx2hcfhfr4pxhbxw";
-    };
+    registrySnapshot = import ./registrySnapshot.nix { inherit fetchFromGitHub; };
   in ''
     rm -f rebar rebar3
     if [ -e "src/${name}.app.src" ]; then
diff --git a/pkgs/development/erlang-modules/registrySnapshot.nix b/pkgs/development/erlang-modules/registrySnapshot.nix
new file mode 100644
index 000000000000..cca3dd0c56b1
--- /dev/null
+++ b/pkgs/development/erlang-modules/registrySnapshot.nix
@@ -0,0 +1,8 @@
+{ fetchFromGitHub }:
+
+fetchFromGitHub {
+  owner = "gleber";
+  repo = "hex-pm-registry-snapshots";
+  rev = "48147b0";
+  sha256 = "0ibfnhrhbka4n6wkhs99fpy3sjab54ip37jgvx2hcfhfr4pxhbxw";
+}
