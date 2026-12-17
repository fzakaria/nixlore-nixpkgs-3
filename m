From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delta: 0.23.0 -> 0.24.0
Date: Thu, 17 Dec 2026 23:54:33 +0000
Message-ID: <604007.patch.ba0e5f2a8dbe@nixpkgs.nixlore.dev>
In-Reply-To: <604007@nixpkgs.nixlore.dev>
References: <604007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604007/commits/ba0e5f2a8dbec6c2ecb6466fa55cf16b8deb1824
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dandavison/delta/compare/0.23.0...0.24.0

Changelog: https://github.com/dandavison/delta/releases/tag/0.24.0
---
 pkgs/by-name/de/delta/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index 50107bddb82d..e3e1bf7f19c4 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   oniguruma,
   libgit2,
+  sqlite,
   stdenv,
   git,
   zlib,
@@ -16,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "delta";
-  version = "0.23.0";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "dandavison";
     repo = "delta";
     tag = finalAttrs.version;
-    hash = "sha256-RiiLQ6QIGMBR+9QhPwWbjkBtB7NiKJY+TrlxYtu48WU=";
+    hash = "sha256-tciWJMIpaGKJxe2BuX+ShaIbuoWif2FnOn6k0qZLiW4=";
   };
 
-  cargoHash = "sha256-p4T/Vz6A8MedrLcMHeqkhiiw8htl3tdMI6GzrgrVpUE=";
+  cargoHash = "sha256-2gniLNM9goN1zK9RzhqoXNH58rTCSagwiXwg+weWF54=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -35,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     oniguruma
     libgit2
+    sqlite
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     zlib
