From: "Legogris" <Legogris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: 1.6.4 -> git-2020-01-16
Date: Fri, 24 Jan 2020 05:13:47 +0000
Message-ID: <77836.rc370476333@nixpkgs.nixlore.dev>
In-Reply-To: <77836.rc367950505@nixpkgs.nixlore.dev>
References: <77836@nixpkgs.nixlore.dev> <77836.rc367950505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77836#discussion_r370476333
X-GitHub-Login: Legogris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -1,37 +1,40 @@
> [...]
>  
>    buildInputs = [ kernel libdrm ];
>  
> -  makeFlags = [
> -    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> -    "KVER=${kernel.modDirVersion}"
> +  patchFlags = [ "-Np1" ];
> +  patches = [

I think they mean that the indentation, prefer something like this:

```
  patches = [
    (fetchpatch {
      url = "https://crazy.dev.frugalware.org/evdi-all-in-one-fixes.patch";
      sha256 = "03hs68v8c2akf8a4rc02m15fzyp14ay70rcx8kwg2y98qkqh7w30";
    })
  ];
```
