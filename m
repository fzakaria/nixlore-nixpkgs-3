From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: optionally use a FHS environment
Date: Tue, 17 Jan 2017 23:28:47 +0000
Message-ID: <21890.rc96536491@nixpkgs.nixlore.dev>
In-Reply-To: <21890.rc96122206@nixpkgs.nixlore.dev>
References: <21890@nixpkgs.nixlore.dev> <21890.rc96122206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21890#discussion_r96536491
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

`lib/vendors` comes from the `nvidia-x11` package (and probably also the packages that provide the OpenCL implementations for AMD and Intel hardware too). It contains ICD files, which contain some information about how the generic OpenCL API is mapped to the device driver. Off the top of my head, I believe `nvidia-x11` provides one ICD file, `nvidia.icd`, which is necessary for the OpenCL API to detect NVIDIA GPUs.

`lib/vendors` is just where this ICD file is currently placed by the derivation of `nvidia-x11`. When I made this change I went for the less destructive option, but in my opinion `etc/OpenCL/vendors` would be the correct location for this file.
