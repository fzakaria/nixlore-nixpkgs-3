From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: 1.6.4 -> git-2020-01-16
Date: Fri, 17 Jan 2020 15:37:54 +0000
Message-ID: <77836.rc367998128@nixpkgs.nixlore.dev>
In-Reply-To: <77836.rc367950997@nixpkgs.nixlore.dev>
References: <77836@nixpkgs.nixlore.dev> <77836.rc367950997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77836#discussion_r367998128
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -1,37 +1,40 @@
> [...]
> +  patches = [
> +     (fetchpatch {   url    = "https://crazy.dev.frugalware.org/evdi-all-in-one-fixes.patch";
> +                     sha256 = "03hs68v8c2akf8a4rc02m15fzyp14ay70rcx8kwg2y98qkqh7w30"; })
>    ];
>  
> +  makeFlags = [ "KVER=${kernel.modDirVersion}" "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ];
> +
>    hardeningDisable = [ "format" "pic" "fortify" ];

Not sure what you mean by "these" but then I have no idea... I just modified current to get it working with git and the patch.
