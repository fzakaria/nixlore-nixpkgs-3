From: "Yossi Eliaz" <zozo123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] boatfactory: enable strictDeps and structured attributes, sort maintainer entry
Date: Fri, 01 Jan 2027 06:49:52 +0000
Message-ID: <610064.patch.d8f41a200b8c@nixpkgs.nixlore.dev>
In-Reply-To: <610064@nixpkgs.nixlore.dev>
References: <610064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610064/commits/d8f41a200b8c9370d963033ae76c6039fa812f3a
X-GitHub-Login: zozo123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Grok Bot
---
 maintainers/maintainer-list.nix         | 10 +++++-----
 pkgs/by-name/bo/boatfactory/package.nix |  3 +++
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2a9d2671ab15..cf9446f0773e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -34124,16 +34124,16 @@
     githubId = 32224410;
     name = "Zoe Roux";
   };
-  zozo123 = {
-    github = "zozo123";
-    githubId = 553010;
-    name = "Yossi Eliaz";
-  };
   zowoq = {
     github = "zowoq";
     githubId = 59103226;
     name = "zowoq";
   };
+  zozo123 = {
+    github = "zozo123";
+    githubId = 553010;
+    name = "Yossi Eliaz";
+  };
   zraexy = {
     email = "zraexy@gmail.com";
     github = "zraexy";
diff --git a/pkgs/by-name/bo/boatfactory/package.nix b/pkgs/by-name/bo/boatfactory/package.nix
index 1216e03a4b54..f2e198792652 100644
--- a/pkgs/by-name/bo/boatfactory/package.nix
+++ b/pkgs/by-name/bo/boatfactory/package.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "boatfactory";
   version = "12.4.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://github.com/zozo123/boat-factory/releases/download/v${finalAttrs.version}/boatfactory-${platform}";
     inherit hash;
