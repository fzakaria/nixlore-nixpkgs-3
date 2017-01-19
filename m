From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: optionally use a FHS environment
Date: Thu, 19 Jan 2017 20:36:02 +0000
Message-ID: <21890.rc96951926@nixpkgs.nixlore.dev>
In-Reply-To: <21890.rc96122206@nixpkgs.nixlore.dev>
References: <21890@nixpkgs.nixlore.dev> <21890.rc96122206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21890#discussion_r96951926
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

I've already researched that a bit, it turns out OpenCL is broken on NixOS right now. Patch to fix it is,  luckily, trivial (and yes, includes using `/etc/OpenCL/vendors`; I'll make a PR soon.
