From: "Luke Clifton" <Luke.Clifton@cba.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] abduco: refactor
Date: Fri, 21 Sep 2018 13:16:58 +0000
Message-ID: <47124.patch.1b6d1b01b555@nixpkgs.nixlore.dev>
In-Reply-To: <47124@nixpkgs.nixlore.dev>
References: <47124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47124/commits/1b6d1b01b555290494194c22c1a29c512032fc3e
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add platforms list.
---
 pkgs/tools/misc/abduco/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/abduco/default.nix b/pkgs/tools/misc/abduco/default.nix
index 604017c180e9..4fc254b76b40 100644
--- a/pkgs/tools/misc/abduco/default.nix
+++ b/pkgs/tools/misc/abduco/default.nix
@@ -10,6 +10,7 @@ stdenv.mkDerivation rec {
         license = licenses.isc;
         description = "Allows programs to be run independently from its controlling terminal";
         maintainers = with maintainers; [ pSub ];
+        platforms = platforms.unix;
     };
 
     CFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-D_DARWIN_C_SOURCE";
