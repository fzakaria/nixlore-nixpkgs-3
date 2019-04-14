From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] patchutils: 0.3.3 -> 0.3.4, keep 0.3.3 for fetchpatch
Date: Sun, 14 Apr 2019 02:49:26 +0000
Message-ID: <59422.rc275138683@nixpkgs.nixlore.dev>
In-Reply-To: <59422.patch.1d883a0fde15@nixpkgs.nixlore.dev>
References: <59422@nixpkgs.nixlore.dev> <59422.patch.1d883a0fde15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59422#discussion_r275138683
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4881,7 +4881,11 @@ in
>  
>    parcellite = callPackage ../tools/misc/parcellite { };
>  
> -  patchutils = callPackage ../tools/text/patchutils { };
> +  patchutils = patchutils_0_3_4;

```suggestion
  patchutils = callPackage ../tools/text/patchutils/0.3.4.nix { };
```
and can drop `patchutils_0_3_4` since we don't have a need to pin 0.3.4.
