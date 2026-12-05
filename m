From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/66] rPackages.VCFArrow: fix build
Date: Sat, 05 Dec 2026 20:28:55 +0000
Message-ID: <598093.patch.984d2b9ba4bf@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/984d2b9ba4bf01677c62863fd11e6df58d047be5
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202855.9_-XxBMLX3dcGmNd1Zs-Q-NNT4re154sz5tdQq4VIa4@z>

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 768d1ffe400e..ea9712c8d700 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1450,6 +1450,7 @@ let
       # See: pkgs/development/web/nodejs/nodejs.nix
       icu
     ];
+    VCFArrow = [ pkgs.zlib ];
     VariantAnnotation = with pkgs; [
       zlib
       curl
