From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iproute2: 4.5.0 -> 4.7.0
Date: Tue, 27 Sep 2016 15:57:17 +0000
Message-ID: <18435.c249909928@nixpkgs.nixlore.dev>
In-Reply-To: <18435@nixpkgs.nixlore.dev>
References: <18435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18435#issuecomment-249909928
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
From a8e3f56c76152e0cdf62fbc903525ac38c649050 Mon Sep 17 00:00:00 2001
From: Alexander Ried <ried@mytum.de>
Date: Tue, 27 Sep 2016 17:49:03 +0200
Subject: [PATCH] iproute2: fix bash completion

apparently bash expects only files in its completion folder and not
subfolders.
---
 pkgs/os-specific/linux/iproute/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/iproute/default.nix b/pkgs/os-specific/linux/iproute/default.nix
index 9d3d76e..6f6c0c6 100644
--- a/pkgs/os-specific/linux/iproute/default.nix
+++ b/pkgs/os-specific/linux/iproute/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     "LIBDIR=$(out)/lib"
     "SBINDIR=$(out)/sbin"
     "MANDIR=$(out)/share/man"
-    "BASH_COMPDIR=$(out)/share/bash-completion/completions/iproute2"
+    "BASH_COMPDIR=$(out)/share/bash-completion/completions"
     "DOCDIR=$(TMPDIR)/share/doc/${name}" # Don't install docs
   ];

-- 
2.10.0
```
should fix it.
