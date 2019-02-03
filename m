From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coredns: init
Date: Sun, 03 Feb 2019 19:35:41 +0000
Message-ID: <54931.rc253315840@nixpkgs.nixlore.dev>
In-Reply-To: <54931.patch.488ce53e5831@nixpkgs.nixlore.dev>
References: <54931@nixpkgs.nixlore.dev> <54931.patch.488ce53e5831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54931#discussion_r253315840
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coredns.nix b/nixos/modules/services/networking/coredns.nix
> @@ -0,0 +1,59 @@
> [...]
> +      description = "Coredns package to use.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.coredns = {
> +      description = "Coredns dns server";
> +      after = [ "network-online.target" ];

I think this should be `network.target`, because `network-online.target` might require DNS to be up, which is what this module might be for.
