From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] riot-web: don't build on hydra as it is only downloading
Date: Sat, 26 Aug 2017 10:51:08 +0000
Message-ID: <28585.patch.1647147cf30f@nixpkgs.nixlore.dev>
In-Reply-To: <28585@nixpkgs.nixlore.dev>
References: <28585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28585/commits/1647147cf30ff77ac3f1a574099a839d4723215a
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/instant-messengers/riot/riot-web.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-web.nix b/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
index beb65900e565..ea6ec1676ec8 100644
--- a/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
+++ b/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
@@ -20,5 +20,6 @@ stdenv.mkDerivation rec {
     maintainers = with stdenv.lib.maintainers; [ bachp ];
     license = stdenv.lib.licenses.asl20;
     platforms = stdenv.lib.platforms.all;
+    hydraPlatforms = [];
   };
 }
