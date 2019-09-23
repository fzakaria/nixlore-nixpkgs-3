From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cri-o service to modules
Date: Mon, 23 Sep 2019 16:23:03 +0000
Message-ID: <68153.rc327208871@nixpkgs.nixlore.dev>
In-Reply-To: <68153.rc326242219@nixpkgs.nixlore.dev>
References: <68153@nixpkgs.nixlore.dev> <68153.rc326242219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68153#discussion_r327208871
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

Other distributions provide a dedicated package for these configuration files, do we want to do this as well? Because the policy file is not directly related to runc and other runtimes could be used with CRI-O as well (like kata containers).
