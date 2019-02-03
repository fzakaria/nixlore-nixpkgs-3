From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coredns: init
Date: Sun, 03 Feb 2019 19:37:56 +0000
Message-ID: <54931.rc253315905@nixpkgs.nixlore.dev>
In-Reply-To: <54931.patch.488ce53e5831@nixpkgs.nixlore.dev>
References: <54931@nixpkgs.nixlore.dev> <54931.patch.488ce53e5831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54931#discussion_r253315905
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coredns.nix b/nixos/modules/services/networking/coredns.nix
> @@ -0,0 +1,59 @@
> [...]
> +      '';
> +      type = types.lines;
> +      description = "Verbatim Corefile to use";
> +    };
> +
> +    package = mkOption {
> +      default = pkgs.coredns;
> +      defaultText = "pkgs.coredns";

FYI, I usually prefer to have such options only when you really need them or there's another good reason it should exist, but some people also like to have the option regardless. See https://github.com/NixOS/nixpkgs/issues/50476
