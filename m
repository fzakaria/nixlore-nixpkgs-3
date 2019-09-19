From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cri-o service to modules
Date: Thu, 19 Sep 2019 15:32:41 +0000
Message-ID: <68153.rc326242219@nixpkgs.nixlore.dev>
In-Reply-To: <68153.patch.4e24af1e0524@nixpkgs.nixlore.dev>
References: <68153@nixpkgs.nixlore.dev> <68153.patch.4e24af1e0524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68153#discussion_r326242219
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

I know nothing about cri-o but it just sounds a bit scary to me on first sight? Is this the correct default?
Please ignore me if this is a stupid question
