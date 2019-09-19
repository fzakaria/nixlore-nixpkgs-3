From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cri-o service to modules
Date: Thu, 19 Sep 2019 16:03:37 +0000
Message-ID: <68153.rc326258062@nixpkgs.nixlore.dev>
In-Reply-To: <68153.rc326242219@nixpkgs.nixlore.dev>
References: <68153@nixpkgs.nixlore.dev> <68153.rc326242219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68153#discussion_r326258062
X-GitHub-Login: saschagrunert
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

Thanks for pointing that out, since I think it is important. For now I would leave it as it is, see the documentation here: https://github.com/containers/image/blob/master/docs/containers-policy.json.5.md#insecureacceptanything

What do you think?
