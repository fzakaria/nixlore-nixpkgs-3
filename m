From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 03 Sep 2019 08:27:11 +0000
Message-ID: <56411.rc320148356@nixpkgs.nixlore.dev>
In-Reply-To: <56411.patch.5308956121a5@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.patch.5308956121a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r320148356
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/railcar.nix b/nixos/modules/virtualisation/railcar.nix
> @@ -0,0 +1,122 @@
> [...]
> +      options = mkOption {
> +        type = with types; loaOf (string);
> +        default = [ "bind" ];
> +        description = ''
> +        Mount options of the filesystem to be used.
> +        
> +        Support optoions are listed in the mount(8) man page. Note that both
> +        filesystem-independent and filesystem-specific options are listed.

Multi-line string contents like this should be indented one extra level.
