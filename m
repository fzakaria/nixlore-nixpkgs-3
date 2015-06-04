From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] ent: clang fix
Date: Thu, 04 Jun 2015 06:53:17 +0000
Message-ID: <8169.patch.4e788d8eb6ed@nixpkgs.nixlore.dev>
In-Reply-To: <8169@nixpkgs.nixlore.dev>
References: <8169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8169/commits/4e788d8eb6ed1fc9cfe3c94744cb491140d1a0ed
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ent/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/ent/default.nix b/pkgs/tools/misc/ent/default.nix
index d6ad7f1d26b0..71b4ec338df3 100644
--- a/pkgs/tools/misc/ent/default.nix
+++ b/pkgs/tools/misc/ent/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ unzip ];
 
+  buildFlags = if stdenv.cc.isClang then [ "CC=clang" ] else null;
+
   installPhase = ''
     mkdir -p $out/bin
     cp ent $out/bin/
