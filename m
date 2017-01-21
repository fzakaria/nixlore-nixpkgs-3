From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: optionally use a FHS environment
Date: Sat, 21 Jan 2017 19:13:23 +0000
Message-ID: <21890.rc97204398@nixpkgs.nixlore.dev>
In-Reply-To: <21890.rc96122206@nixpkgs.nixlore.dev>
References: <21890@nixpkgs.nixlore.dev> <21890.rc96122206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21890#discussion_r97204398
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/boinc/client.nix b/nixos/modules/services/computing/boinc/client.nix
> @@ -6,6 +6,24 @@ let
> [...]
> +      extraBuildCommands = ''
> +        if [ -e lib/vendors ]; then
> +          chmod +w etc
> +          mkdir -p etc/OpenCL
> +          ln -s $(realpath lib/vendors) etc/OpenCL/vendors
> +          chmod -w etc
> +        fi
> +      '';

@abbradar awesome, thanks. It'll still need to optionally depend on `nvidia_x11` since the CUDA libraries are required as well for NVIDIA support, but I'll make OpenCL support a separate option that pulls in `ocl-icd`. This new option ought to cover AMD and Intel GPUs as well.
