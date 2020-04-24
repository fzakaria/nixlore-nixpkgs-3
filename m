From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Fri, 24 Apr 2020 12:42:22 +0000
Message-ID: <85933.rc414545641@nixpkgs.nixlore.dev>
In-Reply-To: <85933.patch.2f7747526cc8@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev> <85933.patch.2f7747526cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#discussion_r414545641
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -58,7 +58,7 @@ let
>  
>          log-driver = mkOption {
>            type = types.str;
> -          default = "none";
> +          default = "journald";

How would this work? `podman` will only write to `journald` or to `stdout` too?
