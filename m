From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yanone-kaffeesatz: set __structuredArttrs, strictDeps
Date: Wed, 16 Dec 2026 23:04:40 +0000
Message-ID: <603444.patch.343847125919@nixpkgs.nixlore.dev>
In-Reply-To: <603444@nixpkgs.nixlore.dev>
References: <603444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603444/commits/3438471259199dee269c9aaf1cbc2745285a2eb6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yanone-kaffeesatz/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
index 446262e0e3be..47f9c050df88 100644
--- a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
+++ b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation {
   pname = "yanone-kaffeesatz";
   version = "2004";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchzip {
     url = "https://yanone.de/2015/data/UIdownloads/Yanone%20Kaffeesatz.zip";
     stripRoot = false;
