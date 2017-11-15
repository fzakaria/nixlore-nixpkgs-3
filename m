From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enlightenment: fix names of setuid wrapped files
Date: Wed, 15 Nov 2017 10:48:53 +0000
Message-ID: <31693.patch.22c85def141a@nixpkgs.nixlore.dev>
In-Reply-To: <31693@nixpkgs.nixlore.dev>
References: <31693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31693/commits/22c85def141a731b7f96c2b7a9291b1fe142cc2a
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/enlightenment.suid-exes.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/enlightenment/enlightenment.suid-exes.patch b/pkgs/desktops/enlightenment/enlightenment.suid-exes.patch
index 0553fcc16bac..7a89309c89ff 100644
--- a/pkgs/desktops/enlightenment/enlightenment.suid-exes.patch
+++ b/pkgs/desktops/enlightenment/enlightenment.suid-exes.patch
@@ -1,5 +1,5 @@
 --- enlightenment-0.22.0.orig/meson/meson_inst.sh	2017-09-25 10:55:43.000000000 -0300
-+++ enlightenment-0.22.0/meson/meson_inst.sh	2017-11-12 09:04:33.356050746 -0200
++++ enlightenment-0.22.0/meson/meson_inst.sh	2017-11-15 08:31:03.336844920 -0200
 @@ -1,6 +1,19 @@
 -#!/bin/sh
 +#!/bin/sh -x
@@ -18,7 +18,7 @@
 +	b=$(basename "$f".orig)
 +	mv -v "$f"{,.orig}
 +	ln -sv /run/wrappers/bin/"$b" "$f"
-+	echo "    \"$b\".source = \"$f\";" >> $w
++	echo "    \"$b\".source = \"$f.orig\";" >> $w
  done
 +
 +echo "  };" >> $w
