From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/42] imatix_gsl: mark broken on linux
Date: Tue, 10 Apr 2018 20:19:54 +0000
Message-ID: <38702.patch.5ee52f9d4e62@nixpkgs.nixlore.dev>
In-Reply-To: <38702@nixpkgs.nixlore.dev>
References: <38702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38702/commits/5ee52f9d4e620c908a733070b2e9fab668678f4a
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/imatix_gsl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/imatix_gsl/default.nix b/pkgs/development/tools/imatix_gsl/default.nix
index 61f211b95802..1d7b22ac5ee0 100644
--- a/pkgs/development/tools/imatix_gsl/default.nix
+++ b/pkgs/development/tools/imatix_gsl/default.nix
@@ -25,5 +25,6 @@ stdenv.mkDerivation rec {
     description = "A universal code generator";
     platforms = platforms.unix;
     maintainers = [ maintainers.moosingin3space ];
+    broken = stdenv.isLinux; # 2018-04-10
   };
 }
