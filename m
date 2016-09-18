From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns: init at 4.0.1
Date: Sun, 18 Sep 2016 11:12:19 +0000
Message-ID: <18718.rc79303481@nixpkgs.nixlore.dev>
In-Reply-To: <18718.patch.b0a1c0b343a0@nixpkgs.nixlore.dev>
References: <18718@nixpkgs.nixlore.dev> <18718.patch.b0a1c0b343a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18718#discussion_r79303481
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/powerdns.nix b/nixos/modules/services/networking/powerdns.nix
> @@ -0,0 +1,65 @@
> [...]
> +        default = false;
> +        description = "Whether to enable Powerdns domain name server.";
> +      };
> +
> +      package = mkOption {
> +        default = pkgs.powerdns;
> +        defaultText = "pkgs.powerdns";
> +        description = "Which powerdns derivation to use";

Missing a dot here
Also is it really necessary to make the package configurable? it's only necessary if there is more pdns pkg in nixpkgs and you want to run multiple instances of the service with different pkgs
