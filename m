From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Sat, 14 Mar 2020 06:22:45 +0000
Message-ID: <82537.rc392561578@nixpkgs.nixlore.dev>
In-Reply-To: <82537.rc392561240@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.rc392561240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r392561578
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -0,0 +1,59 @@
> [...]
> +    enable = mkEnableOption "Tailscale daemon";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.tailscale;
> +      defaultText = "pkgs.tailscale";
> +      description = "The package providing Tailscale.";
> +    };

Later, I would like to provide derivations for unstable builds of tailscale, built from our CI. I'm not sure how to integrate this cleanly, but at least for the NixOS machines that we run, we would like a way to easily override the package to a different derivation.

Is your suggestion that we should do this by overlaying `pkgs.tailscale` in our own NixOS configs? (Sorry if this is an obvious question, I haven't done overlays yet)
