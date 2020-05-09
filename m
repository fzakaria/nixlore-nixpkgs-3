From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: enable module signing
Date: Sat, 09 May 2020 20:29:32 +0000
Message-ID: <87426.rc422542475@nixpkgs.nixlore.dev>
In-Reply-To: <87426.patch.35f733f1bbca@nixpkgs.nixlore.dev>
References: <87426@nixpkgs.nixlore.dev> <87426.patch.35f733f1bbca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87426#discussion_r422542475
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16792,6 +16792,13 @@ in
>      inherit kernel;
>      inherit (kernel) stdenv; # in particular, use the same compiler by default
>  
> +    autoModuleSignHook = kernel: makeSetupHook
> +      { substitutions =
> +        { kernel = kernel.dev + "/lib/modules/${kernel.modDirVersion}/build";
> +          hash = if (kernel.configfile.structuredConfig ? MODULE_SIG_HASH)

Another shortcoming, due to differing hash algos, we need to specify a default or read it in from the output config.
