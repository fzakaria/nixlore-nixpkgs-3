From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: add TimeoutStartSec option
Date: Fri, 09 Aug 2019 04:08:26 +0000
Message-ID: <65661.rc312322985@nixpkgs.nixlore.dev>
In-Reply-To: <65661.patch.eba686ddfad9@nixpkgs.nixlore.dev>
References: <65661@nixpkgs.nixlore.dev> <65661.patch.eba686ddfad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65661#discussion_r312322985
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -571,6 +576,16 @@ in
> [...]
>              };
>  
> +		    timeoutStartSec = mkOption {
> +		      type = types.str;
> +		      default = "1min";
> +		      description = ''
> +		        Time for the container to start. In case of a timeout,
> +		        the container processes get killed. See systemd.time(7)

You can use the `<citerefentry><refentrytitle>man</refentrytitle><manvolnum>1</manvolnum></citerefentry>` incantation here
