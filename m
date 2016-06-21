From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] texlive: use a cuni.cz mirror temporarily
Date: Tue, 21 Jun 2016 10:24:54 +0000
Message-ID: <16391.patch.a787994fef5e@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391/commits/a787994fef5e38814835712c168e7d28d5df88e6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... to avoid testers getting hash mismatches.
---
 pkgs/tools/typesetting/tex/texlive-new/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texlive-new/default.nix b/pkgs/tools/typesetting/tex/texlive-new/default.nix
index 6f68d4c49073..685f266adbee 100644
--- a/pkgs/tools/typesetting/tex/texlive-new/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive-new/default.nix
@@ -104,7 +104,8 @@ let
       urlPrefix = args.urlPrefix or
       # XXX XXX XXX FIXME: mirror the snapshot XXX XXX XXX XXX XXX XXX XXX XXX XXX XXX XXX XXX XXX XXX
       #  ("${mirror}/pub/tex/historic/systems/texlive/${bin.texliveYear}/tlnet-final/archive");
-        http://mirror.ctan.org/tex-archive/systems/texlive/tlnet/archive;
+      #  http://mirror.ctan.org/tex-archive/systems/texlive/tlnet/archive;
+        http://lipa.ms.mff.cuni.cz/~cunav5am/nix/texlive-2016;
       # beware: standard mirrors http://mirror.ctan.org/ don't have releases
       #mirror = "http://ftp.math.utah.edu"; # ftp://tug.ctan.org no longer works, although same IP
     in
