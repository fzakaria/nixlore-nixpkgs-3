From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a containerd module
Date: Wed, 06 May 2020 07:22:30 +0000
Message-ID: <34402.rc420590801@nixpkgs.nixlore.dev>
In-Reply-To: <34402.rc305612135@nixpkgs.nixlore.dev>
References: <34402@nixpkgs.nixlore.dev> <34402.rc305612135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34402#discussion_r420590801
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
> @@ -0,0 +1,91 @@
> [...]
> +        ExecStart = [
> +          ""
> +        ''
> +          ${pkgs.containerd}/bin/containerd \
> +          ${cfg.extraOptions}
> +        ''];
> +      };
> +      path = [ pkgs.containerd ] ++ cfg.packages;

I think it is required to get `containerd-shim` and some other `containerd-*` commands (mainly the shims)
