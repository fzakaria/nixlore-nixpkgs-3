From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_rpm-ostree:_2018.5_=E2=86=92_2019.1?=
Date: Tue, 08 Jan 2019 05:07:18 +0000
Message-ID: <50953.c452177080@nixpkgs.nixlore.dev>
In-Reply-To: <50953@nixpkgs.nixlore.dev>
References: <50953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50953#issuecomment-452177080
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jlebon The issue only occurs when building introspection. Apparently g-i’s `dumper.py` also needs to link the _temporary binary_ against `curl` but the flags are only passed to `PKGDEP_RPMOSTREE_RS`, not to `RpmOstree_1_0_gir_CFLAGS`. I fixed it with the following simple patch:

```patch
--- a/configure.ac
+++ b/configure.ac
@@ -103,7 +103,7 @@
 				     ostree-1 >= 2018.9
 				     libsystemd
 				     polkit-gobject-1
-				     rpm librepo libsolv
+				     rpm librepo libsolv libcurl
 				     libarchive])
 
 dnl -ldl: https://github.com/ostreedev/ostree/commit/1f832597fc83fda6cb8daf48c4495a9e1590774c
```
