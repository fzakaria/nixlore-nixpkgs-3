From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rdedup: mark broken on Darwin
Date: Sun, 10 Feb 2019 17:09:39 +0000
Message-ID: <55530.patch.5badcb80738d@nixpkgs.nixlore.dev>
In-Reply-To: <55530@nixpkgs.nixlore.dev>
References: <55530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55530/commits/5badcb80738da3d044d189b3547154a20093bf17
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/rdedup/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/backup/rdedup/default.nix b/pkgs/tools/backup/rdedup/default.nix
index dacf42a38a30..461d1747acf9 100644
--- a/pkgs/tools/backup/rdedup/default.nix
+++ b/pkgs/tools/backup/rdedup/default.nix
@@ -23,6 +23,8 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ openssl libsodium lzma ]
     ++ (stdenv.lib.optional stdenv.isDarwin Security);
 
+  broken = stdenv.isDarwin;
+
   configurePhase = ''
     export LIBCLANG_PATH="${llvmPackages.libclang}/lib"
   '';
