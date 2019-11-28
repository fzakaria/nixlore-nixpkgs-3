From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xvfb-run: clean up and update package
Date: Thu, 28 Nov 2019 16:21:07 +0000
Message-ID: <74499.rc351864948@nixpkgs.nixlore.dev>
In-Reply-To: <74499.rc351855277@nixpkgs.nixlore.dev>
References: <74499@nixpkgs.nixlore.dev> <74499.rc351855277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74499#discussion_r351864948
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xvfb-run/default.nix b/pkgs/tools/misc/xvfb-run/default.nix
> @@ -29,9 +29,9 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with stdenv.lib; {
> -    description = ''Starter script for an instance of Xvfb, the "fake" X server'';
> -    inherit (src.meta) homepage;
> -    license = licenses.gpl2;
> +    description = "A wrapper for the Xvfb command which simplifies the task of running commands";
> +    homepage = src.meta.homepage +  "debian/local";

I saw the usage of `inherit (src.meta) homepage;` in some packages lately and I liked the style.

In this case, the homepage line gets noticeably shorter, from 107 (when using the full path to `debian/local`) to 74 characters.

```
    homepage = "https://salsa.debian.org/xorg-team/xserver/xorg-server/tree/debian-unstable/debian/local";
```

vs

```
    homepage = src.meta.homepage +  "/tree/debian-unstable/debian/local";
```
(current version is incomplete, will be fixed)
