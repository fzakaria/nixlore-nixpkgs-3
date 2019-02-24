From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_01/12]_stdenvAdapters:_don=E2=80=99t_separate_debug_info?= =?utf-8?q?_with_static_binaries?=
Date: Sun, 24 Feb 2019 07:48:44 +0000
Message-ID: <56281.patch.b5c60800052f@nixpkgs.nixlore.dev>
In-Reply-To: <56281@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281/commits/b5c60800052f75a70a290409298c30bb58c1fce8
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

separateDebugInfo doesn’t seem to work with makeStaticBinaries.
---
 pkgs/stdenv/adapters.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 7823d6413442..ba534016d97d 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -44,6 +44,7 @@ rec {
       then throw "Cannot build fully static binaries on Darwin/macOS"
       else stdenv'.mkDerivation (args // {
         NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + " -static";
+        separateDebugInfo = false;
         configureFlags = (args.configureFlags or []) ++ [
             "--disable-shared" # brrr...
           ];
