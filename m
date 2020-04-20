From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation.podman: Init module
Date: Mon, 20 Apr 2020 10:07:29 +0000
Message-ID: <85604.rc411255342@nixpkgs.nixlore.dev>
In-Reply-To: <85604.rc411225141@nixpkgs.nixlore.dev>
References: <85604@nixpkgs.nixlore.dev> <85604.rc411225141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85604#discussion_r411255342
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    environment.systemPackages = [
> +      pkgs.podman # Docker compat
> +      pkgs.runc # Container runtime

Hum I am using `runc` with rootless support. I think in the latests rc(s) it supports it
