From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] parson: provide pkg-config in nativeBuildInputs
Date: Mon, 14 Dec 2026 23:15:46 +0000
Message-ID: <602550.patch.67e86fcde5c2@nixpkgs.nixlore.dev>
In-Reply-To: <602550@nixpkgs.nixlore.dev>
References: <602550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602550/commits/67e86fcde5c2e023b4654f51f0dc7b1f91cddba8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parson/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/parson/package.nix b/pkgs/by-name/pa/parson/package.nix
index 741778ea66f1..83a966c7f1e4 100644
--- a/pkgs/by-name/pa/parson/package.nix
+++ b/pkgs/by-name/pa/parson/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   meson,
   ninja,
+  pkg-config,
   testers,
 }:
 
@@ -24,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     meson
     ninja
+    pkg-config
   ];
 
   passthru.tests.pkg-config = testers.hasPkgConfigModules {
