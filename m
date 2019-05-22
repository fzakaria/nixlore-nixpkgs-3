From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: fix darwin build
Date: Wed, 22 May 2019 13:29:36 +0000
Message-ID: <59795.rc286489957@nixpkgs.nixlore.dev>
In-Reply-To: <59795.rc285137728@nixpkgs.nixlore.dev>
References: <59795@nixpkgs.nixlore.dev> <59795.rc285137728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59795#discussion_r286489957
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -70,6 +75,7 @@ stdenv.mkDerivation rec {
>        "--enable-fhs"
>        "--sysconfdir=/etc"
>        "--localstatedir=/var"
> +      "--disable-rpath"

I did build both variants, the binaries basically look the same:

```
--- /tmp/foo1	2019-05-22 15:27:28.882083224 +0200
+++ /tmp/foo2	2019-05-22 15:27:33.268065308 +0200
@@ -93,7 +93,7 @@
  0x0000000000000001 (NEEDED)             Shared library: [libjansson.so.4]
  0x0000000000000001 (NEEDED)             Shared library: [libz.so.1]
  0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
- 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/jhgwg5h49bg42vdva80yad5j27mlp0na-samba-4.10.2/lib/samba:/nix/store/xw6qh505pmwsn3q4w5pp488jad18yjlc-krb5-1.17/lib:/nix/store/jhgwg5h49bg42vdva80yad5j27mlp0na-samba-4.10.2/lib:/nix/store/bfq0l29ifpn9r3yi6viz9dvmc7s528gf-popt-1.16/lib:/nix/store/j2450pgy4lhp41im86cfzr7mwlcnfx4z-jansson-2.12/lib:/nix/store/iiymx8j7nlar3gc23lfkcscvr61fng8s-zlib-1.2.11/lib:/nix/store/cksgpzwcdywfaqyj4w17w3qp1lszbw2m-libbsd-0.9.1/lib:/nix/store/p5synzdykdch5cgw2qhzqbc4715lzsch-systemd-239.20190219-lib/lib:/nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib]
+ 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/69mi99d2c6pgdls45j0zxpsrwah2di24-samba-4.10.2/lib/samba:/nix/store/69mi99d2c6pgdls45j0zxpsrwah2di24-samba-4.10.2/lib:/nix/store/xw6qh505pmwsn3q4w5pp488jad18yjlc-krb5-1.17/lib:/nix/store/bfq0l29ifpn9r3yi6viz9dvmc7s528gf-popt-1.16/lib:/nix/store/j2450pgy4lhp41im86cfzr7mwlcnfx4z-jansson-2.12/lib:/nix/store/iiymx8j7nlar3gc23lfkcscvr61fng8s-zlib-1.2.11/lib:/nix/store/cksgpzwcdywfaqyj4w17w3qp1lszbw2m-libbsd-0.9.1/lib:/nix/store/p5synzdykdch5cgw2qhzqbc4715lzsch-systemd-239.20190219-lib/lib:/nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib]
  0x000000000000000c (INIT)               0x2000
  0x000000000000000d (FINI)               0x2d44
  0x0000000000000019 (INIT_ARRAY)         0x46b0
```

So I guess it's fine to keep stick to what upstream recommends for packaging.
