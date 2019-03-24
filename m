From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Librem5 phone apps
Date: Sun, 24 Mar 2019 21:24:29 +0000
Message-ID: <57614.c476001622@nixpkgs.nixlore.dev>
In-Reply-To: <57614@nixpkgs.nixlore.dev>
References: <57614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57614#issuecomment-476001622
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `ell` but it does not see dbus for some unknown reason – even though the patch bellow does print the flags:

```
PKG_CONFIG_PATH=/nix/store/7305ma71607da71zk4qaz0jgd8mim657-dbus-1.12.12-dev/lib/pkgconfig:/nix/store/cfjdwacdkkmq1djxn5jv3nv2gdjxzaz9-expat-2.2.6-dev/lib/pkgconfig:/nix/store/7305ma71607da71zk4qaz0jgd8mim657-dbus-1.12.12-dev/lib/pkgconfig:/nix/store/cfjdwacdkkmq1djxn5jv3nv2gdjxzaz9-expat-2.2.6-dev/lib/pkgconfig
[...]
-L/nix/store/h4qg4vb2lx699pv5csy2wp2g0vkhiycr-dbus-1.12.12-lib/lib -ldbus-1
```


```patch
diff --git a/pkgs/development/libraries/ell/default.nix b/pkgs/development/libraries/ell/default.nix
index ace9be2ac96..70a445a5f8b 100644
--- a/pkgs/development/libraries/ell/default.nix
+++ b/pkgs/development/libraries/ell/default.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation rec {
      sha256 = "0yk1qmvpy61qp82bb0w55n062jqzlkzbz0b1v5k763j98czz9rvz";
   };
 
+  preConfigure = ''
+    env
+    pkg-config --libs dbus-1
+    '';
+
   patches = [
     ./fix-dbus-tests.patch
   ];
diff --git a/pkgs/development/libraries/ell/fix-dbus-tests.patch b/pkgs/development/libraries/ell/fix-dbus-tests.patch
index 483114629ae..4e5effba511 100644
--- a/pkgs/development/libraries/ell/fix-dbus-tests.patch
+++ b/pkgs/development/libraries/ell/fix-dbus-tests.patch
@@ -10,10 +10,12 @@
  pkgconfigdir = $(libdir)/pkgconfig
 --- a/configure.ac
 +++ b/configure.ac
-@@ -129,6 +129,10 @@
+@@ -129,6 +129,12 @@
  	AC_CHECK_PROG(have_xxd, [xxd], [yes], [no])
  fi
  
++PKG_CHECK_MODULES(DBUS, dbus-1, dummy=yes,
++			AC_MSG_ERROR(D-Bus is required for running tests))
 +PKG_CHECK_VAR(DBUS_DAEMONDIR, dbus-1, daemondir, dummy=yes,
 +			AC_MSG_ERROR(D-Bus is required for running tests))
 +

```
