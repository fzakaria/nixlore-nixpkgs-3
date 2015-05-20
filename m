From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update network-manager to 1.0.2
Date: Wed, 20 May 2015 19:32:11 +0000
Message-ID: <7913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7913
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following patch to `network-manager/default.nix`:

``` patch
diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
index 899577c..0433aef 100644
--- a/pkgs/tools/networking/network-manager/default.nix
+++ b/pkgs/tools/networking/network-manager/default.nix
@@ -5,11 +5,11 @@

 stdenv.mkDerivation rec {
   name = "network-manager-${version}";
-  version = "1.0.0";
+  version = "1.0.2";

   src = fetchurl {
     url = "mirror://gnome/sources/NetworkManager/1.0/NetworkManager-${version}.tar.xz";
-    sha256 = "0isrv1875whysnrf3fd1cz96xwd54nvj1rijk3fmx5qccznayris";
+    sha256 = "1zq8jm1rc7n7amqa9xz1v93w2jnczg6942gyijsdpgllfiq8b4rm";
   };

   preConfigure = ''

```

here is an error message we get as a result:

```
dns-manager/nm-dns-manager.c: In function 'dispatch_resolvconf':
dns-manager/nm-dns-manager.c:438:25: error: 'G_IO_ERROR' undeclared (first use in this function)
     g_set_error (error, G_IO_ERROR, g_io_error_from_errno (errnosv),
                         ^
dns-manager/nm-dns-manager.c:438:25: note: each undeclared identifier is reported only once for each function it appears in
dns-manager/nm-dns-manager.c:438:37: warning: implicit declaration of function 'g_io_error_from_errno' [-Wimplicit-function-declaration]
     g_set_error (error, G_IO_ERROR, g_io_error_from_errno (errnosv),
                                     ^
Makefile:1494: recipe for target 'nm-dns-manager.lo' failed
make[4]: *** [nm-dns-manager.lo] Error 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7913
