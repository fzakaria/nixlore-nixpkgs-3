From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.borgbackup fails
Date: Fri, 11 Sep 2020 22:00:47 +0000
Message-ID: <64471.c691330535@nixpkgs.nixlore.dev>
In-Reply-To: <64471@nixpkgs.nixlore.dev>
References: <64471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64471#issuecomment-691330535
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just needed `keyutils` to get something else built statically. I managed to get it building with the following patch:

``` patch
diff --git a/pkgs/os-specific/linux/keyutils/default.nix b/pkgs/os-specific/linux/keyutils/default.nix
index 553b0b87f41..1139fe5b5f4 100644
--- a/pkgs/os-specific/linux/keyutils/default.nix
+++ b/pkgs/os-specific/linux/keyutils/default.nix
@@ -23,10 +23,14 @@ stdenv.mkDerivation rec {
     ./conf-symlink.patch
   ];

+  postPatch = ''
+    sed -ie 's/\-shared/\-static/g' Makefile
+  '';
+
   BUILDDATE = "1970-01-01";
   outputs = [ "out" "lib" "dev" ];

-  installFlags = [
+  makeFlags = [
     "ETCDIR=$(out)/etc"
     "BINDIR=$(out)/bin"
     "SBINDIR=$(out)/sbin"
@@ -35,6 +39,8 @@ stdenv.mkDerivation rec {
     "INCLUDEDIR=$(dev)/include"
     "LIBDIR=$(lib)/lib"
     "USRLIBDIR=$(lib)/lib"
+    "NO_ARLIB=0"
+    "NO_SOLIB=1"
   ];

   meta = with stdenv.lib; {
```

I didn't do further research on this, however e.g. `openssh` seems to break on `pkgsStatic` as well.
