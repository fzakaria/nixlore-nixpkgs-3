From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aws-xray-daemon-V3.0.0 | awx-xray-daemon: init at V3.0.0
Date: Sun, 03 Feb 2019 16:53:10 +0000
Message-ID: <53565.rc253309876@nixpkgs.nixlore.dev>
In-Reply-To: <53565.patch.466b8ec90060@nixpkgs.nixlore.dev>
References: <53565@nixpkgs.nixlore.dev> <53565.patch.466b8ec90060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53565#discussion_r253309876
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/aws-xray-daemon.nix b/nixos/modules/services/monitoring/aws-xray-daemon.nix
> @@ -0,0 +1,49 @@
> [...]
> +      description = "Whether to enable aws-xray-daemon service";
> +      default = false;
> +      type = types.bool;
> +    };
> +
> +    package = mkOption {
> +      description = "Which aws-xray-daemon package to use";
> +      default = pkgs.aws-xray-daemon;

You need to add `defaultText = "pkgs.aws-xray-daemon";`, because otherwise the docs will rebuild when this package changes.

I want to point out that I personally don't like to have such options without a good reason, there's mixed opinions on this, see https://github.com/NixOS/nixpkgs/issues/50476.
