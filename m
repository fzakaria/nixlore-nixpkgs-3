From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] APG: use urandom instead of random.
Date: Mon, 09 May 2016 09:04:09 +0000
Message-ID: <15315.patch.b8dad894d996@nixpkgs.nixlore.dev>
In-Reply-To: <15315@nixpkgs.nixlore.dev>
References: <15315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15315/commits/b8dad894d9966ebf9905bae3d34c49c22396f4f5
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/apg/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/apg/default.nix b/pkgs/tools/security/apg/default.nix
index 24d88517b6a4..c93c5b5982d2 100644
--- a/pkgs/tools/security/apg/default.nix
+++ b/pkgs/tools/security/apg/default.nix
@@ -7,6 +7,7 @@ stdenv.mkDerivation rec {
   };
   configurePhase = ''
     substituteInPlace Makefile --replace /usr/local "$out"
+    substituteInPlace rnd.h --replace "/dev/random" "/dev/urandom"
   '';
 
   patches = [ ./apg.patch ];
