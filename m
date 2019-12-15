From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xplanet: 1.3.0 -> 1.3.1
Date: Sun, 15 Dec 2019 00:36:32 +0000
Message-ID: <75388.rc357946073@nixpkgs.nixlore.dev>
In-Reply-To: <75388.patch.3772d04e1ca8@nixpkgs.nixlore.dev>
References: <75388@nixpkgs.nixlore.dev> <75388.patch.3772d04e1ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75388#discussion_r357946073
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/xplanet/default.nix b/pkgs/applications/science/astronomy/xplanet/default.nix
> @@ -1,29 +1,38 @@
> [...]
>  
>    NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing";
>  
> -  meta = {
> +  meta = with stdenv.lib; {
>      description = "Renders an image of the earth or other planets into the X root window";
>      homepage = http://xplanet.sourceforge.net;
>      license = "GPL";

```suggestion
    license = licenses.gpl2;
```
according to the COPYING file from the source archive
