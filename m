From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trx: use PREFIX
Date: Thu, 03 Jan 2019 16:29:59 +0000
Message-ID: <53324.patch.38a710583bee@nixpkgs.nixlore.dev>
In-Reply-To: <53324@nixpkgs.nixlore.dev>
References: <53324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53324/commits/38a710583bee68afcc9d7a000184e998a017d091
X-GitHub-Login: hansjoergschurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is usually more sound then DESTDIR. Especially when it is
backed into the binary.
---
 pkgs/tools/audio/trx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/trx/default.nix b/pkgs/tools/audio/trx/default.nix
index 101d7b96e283..a4dd7197be0f 100644
--- a/pkgs/tools/audio/trx/default.nix
+++ b/pkgs/tools/audio/trx/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ alsaLib libopus ortp bctoolbox ];
-  makeFlags = [ "DESTDIR=$(out)" ];
+  makeFlags = [ "PREFIX=$(out)" ];
 
   meta = with stdenv.lib; {
     description = "A simple toolset for broadcasting live audio using RTP/UDP and Opus";
