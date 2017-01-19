From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: optionally use a FHS environment
Date: Thu, 19 Jan 2017 12:22:14 +0000
Message-ID: <21890.rc96848761@nixpkgs.nixlore.dev>
In-Reply-To: <21890.rc96122206@nixpkgs.nixlore.dev>
References: <21890@nixpkgs.nixlore.dev> <21890.rc96122206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21890#discussion_r96848761
X-GitHub-Login: abbradar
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

I'm not sure on OpenCL story but we should probably see how/if it works on NixOS currently, what paths are used etc. Probably we should have `nvidia-x11` installing it in the correct place.

BTW, you can make this less hacky by adding a bogus package with symlink to the environment:

```
pkg = runCommand "nvidia-opencl" {} ''
  mkdir -p $out/etc/OpenCL
  ln -s ${nvidia-x11}/lib/vendors $out/etc/OpenCL
'';
