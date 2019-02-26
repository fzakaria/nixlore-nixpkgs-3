From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 26 Feb 2019 13:18:04 +0000
Message-ID: <56411.rc260279075@nixpkgs.nixlore.dev>
In-Reply-To: <56411.rc260272721@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.rc260272721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r260279075
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/railcar.nix b/nixos/modules/virtualisation/railcar.nix
> @@ -0,0 +1,84 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services = flip mapAttrs' cfg.containers (container: containerConfig:
> +      nameValuePair "${container}" {
> +        enable = true;
> +        serviceConfig = let

I'm not sure I can? The only `let` in that block that is globally applicable is the `ociRunner`, which, as you pointed out, should probably be inlined.

Or am I misunderstanding how this would work?
