From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: vendor debian patches
Date: Thu, 16 Aug 2018 01:56:11 +0000
Message-ID: <45097.rc210459000@nixpkgs.nixlore.dev>
In-Reply-To: <45097.patch.0c119682cef9@nixpkgs.nixlore.dev>
References: <45097@nixpkgs.nixlore.dev> <45097.patch.0c119682cef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45097#discussion_r210459000
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
> @@ -10,16 +10,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    patches = [
> -    (fetchpatch rec {
> -      name = "CVE-2016-9296.patch";
> -      url = "https://salsa.debian.org/debian/p7zip/raw/debian/${version}+dfsg-6/debian/patches/12-${name}";
> -      sha256 = "09wbkzai46bwm8zmplsz0m4jck3qn7snr68i9p1gsih300zidj0m";

I guess they rebased and moved the tag?  Strange.

```
$ nix-prefetch-url https://salsa.debian.org/debian/p7zip/raw/debian/16.02+dfsg-6/debian/patches/12-CVE-2016-9296.patch
0inblicg24gcbaq84n0mr6w4yc5ak65mh9wxml96wlhdf7ph2i3m
```
