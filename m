From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: fix darwin build
Date: Fri, 17 May 2019 16:47:22 +0000
Message-ID: <59795.rc285204578@nixpkgs.nixlore.dev>
In-Reply-To: <59795.rc285137728@nixpkgs.nixlore.dev>
References: <59795@nixpkgs.nixlore.dev> <59795.rc285137728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59795#discussion_r285204578
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -70,6 +75,7 @@ stdenv.mkDerivation rec {
>        "--enable-fhs"
>        "--sysconfdir=/etc"
>        "--localstatedir=/var"
> +      "--disable-rpath"

Not sure. According to https://wiki.samba.org/index.php/Waf 

```
For distribution packagers, rpath is rarely wanted, and is often forbidden. 
So if you are making a distribution of Samba or one of our standalone libraries, 
you should use:

waf configure --disable-rpath
```
