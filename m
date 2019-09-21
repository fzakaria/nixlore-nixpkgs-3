From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cri-o service to modules
Date: Sat, 21 Sep 2019 14:17:43 +0000
Message-ID: <68153.rc326861489@nixpkgs.nixlore.dev>
In-Reply-To: <68153.rc326242219@nixpkgs.nixlore.dev>
References: <68153@nixpkgs.nixlore.dev> <68153.rc326242219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68153#discussion_r326861489
X-GitHub-Login: zimbatm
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

Seems like good default. It will behave just like docker where images can be pulled left and right. Let's start like this and then add a new nixos option later, if there is demand to configure it.
