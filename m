From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslsplit: init at 0.5.5
Date: Thu, 01 Aug 2019 10:21:37 +0000
Message-ID: <63922.rc309626981@nixpkgs.nixlore.dev>
In-Reply-To: <63922.patch.e7d12a474c84@nixpkgs.nixlore.dev>
References: <63922@nixpkgs.nixlore.dev> <63922.patch.e7d12a474c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63922#discussion_r309626981
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sslsplit/default.nix b/pkgs/tools/networking/sslsplit/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = version;
> +    sha256 = "1zl6058ls591w3qizzgns8nb9d0n7mwygda2l3wis9jlfzj92mis";
> +  };
> +
> +  buildInputs = [ openssl libevent libpcap libnet zlib ];
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"

Using `DESTDIR=$(out) PREFIX=` is not a good idea because if the source code is hardcoding `PREFIX "foo"`, it will try to open `foo` instead of `$out/foo`.

Instead you should apply the following patch:

```patch
diff --git a/pkgs/tools/networking/sslsplit/default.nix b/pkgs/tools/networking/sslsplit/default.nix
index 087ec7c179d..bcf9b0faa34 100644
--- a/pkgs/tools/networking/sslsplit/default.nix
+++ b/pkgs/tools/networking/sslsplit/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, openssl, libevent, libpcap, libnet, zlib }:
+{ stdenv, fetchFromGitHub, fetchpatch, openssl, libevent, libpcap, libnet, zlib }:
 
 stdenv.mkDerivation rec {
   pname = "sslsplit";
@@ -11,11 +11,19 @@ stdenv.mkDerivation rec {
     sha256 = "1zl6058ls591w3qizzgns8nb9d0n7mwygda2l3wis9jlfzj92mis";
   };
 
+  patches = [
+    # Do not try to create /var directory
+    (fetchpatch {
+      url = https://github.com/droe/sslsplit/commit/40c22d725668fe44a9acba0358e1e08298a75b02.patch;
+      sha256 = "0z1vhfr50x8mf7k5pxkn2dxws5k0r8cdz715p241azh2773ms1sn";
+      excludes = [ "NEWS.md" ];
+    })
+  ];
+
   buildInputs = [ openssl libevent libpcap libnet zlib ];
 
   makeFlags = [
-    "DESTDIR=$(out)"
-    "PREFIX="
+    "PREFIX=${placeholder "out"}"
     "OPENSSL_BASE=${openssl.dev}"
     "LIBEVENT_BASE=${libevent.dev}"
     "LIBPCAP_BASE=${libpcap}"
```
