From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elf-header: Init at <libc version>
Date: Sat, 15 Sep 2018 05:37:13 +0000
Message-ID: <46574.rc217876577@nixpkgs.nixlore.dev>
In-Reply-To: <46574.patch.846b44b2e958@nixpkgs.nixlore.dev>
References: <46574@nixpkgs.nixlore.dev> <46574.patch.846b44b2e958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46574#discussion_r217876577
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -13,7 +11,7 @@ let
>        inherit sha256;
>      };
>  
> -    ARCH = stdenvNoCC.hostPlatform.platform.kernelArch;
> +    ARCH = stdenvNoCC.hostPlatform.platform.kernelArch or (throw "missing kernelArch");

Without this, there's tons of eval failures in `pkgs` in `release.nix`. This is from downstream portable packages depending on transitive `glibc`, since meta platform throwing is disabled.
