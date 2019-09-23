From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cri-o service to modules
Date: Mon, 23 Sep 2019 15:48:50 +0000
Message-ID: <68153.rc327192516@nixpkgs.nixlore.dev>
In-Reply-To: <68153.rc326242219@nixpkgs.nixlore.dev>
References: <68153@nixpkgs.nixlore.dev> <68153.rc326242219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68153#discussion_r327192516
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
> @@ -0,0 +1,106 @@
> [...]
> +
> +      [crio.runtime]
> +      conmon = "${pkgs.conmon}/bin/conmon"
> +      log_level = "${cfg.logLevel}"
> +      manage_network_ns_lifecycle = true
> +    '';
> +    environment.etc."containers/policy.json".text = ''
> +      {"default": [{"type": "insecureAcceptAnything"}]}

At some point, we want to move this line to a `virtualization.runc` module, as for example `podman` will try to look for this file too, as both podman, cri-o and many other CRI implementations use `/etc/containers` and `conmon` for tasks.  But we can do that once we try to package those. We should just not forget to do that at some point
