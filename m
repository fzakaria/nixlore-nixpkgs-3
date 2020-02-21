From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssb-patchwork: 3.17.2 -> 3.17.4
Date: Fri, 21 Feb 2020 07:58:53 +0000
Message-ID: <80446.c589541661@nixpkgs.nixlore.dev>
In-Reply-To: <80446@nixpkgs.nixlore.dev>
References: <80446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80446#issuecomment-589541661
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a nixpkgs comitter: I can't update this branch. However, the 3.17.4 update does fix the issue (which I did not stumbled upon yet) for me.

Here's the patch:
```patch
From 182ada4a0e48d24922f21b03b1347c09f2b9691a Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?F=C3=A9lix=20Baylac-Jacqu=C3=A9?= <felix@alternativebit.fr>
Date: Fri, 21 Feb 2020 08:53:53 +0100
Subject: [PATCH] ssb-patchwork: 3.17.4 -> 3.17.4

---
 pkgs/applications/networking/ssb/patchwork/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
index 9086e329d97..a332ac665c0 100644
--- a/pkgs/applications/networking/ssb/patchwork/default.nix
+++ b/pkgs/applications/networking/ssb/patchwork/default.nix
@@ -2,12 +2,12 @@
 
 let
   pname = "ssb-patchwork";
-  version = "3.17.3";
+  version = "3.17.4";
   name = "Patchwork-${version}";
 
   src = fetchurl {
     url = "https://github.com/ssbc/patchwork/releases/download/v${version}/${name}.AppImage";
-    sha256 = "03jvsf7rf7njhhl1ypdix31kdwaxbmmg3v6kkk7xljb2ha27q457";
+    sha256 = "0mjyrd0d9wfsfd9ajg1xf7ijg4k8jp76swjsiydxpgfk1sdljswv";
   };
 
   binary = appimageTools.wrapType2 {
-- 
2.23.1
```
Thanks for the heads up @utdemir !
