From: "DeltaEvo" <DeltaEvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coredns: init
Date: Sun, 03 Feb 2019 20:05:58 +0000
Message-ID: <54931.rc253317022@nixpkgs.nixlore.dev>
In-Reply-To: <54931.rc253315905@nixpkgs.nixlore.dev>
References: <54931@nixpkgs.nixlore.dev> <54931.rc253315905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54931#discussion_r253317022
X-GitHub-Login: DeltaEvo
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

Here there is a good reason, coredns has a plugin system, these plugins should be enabled at compilation time by modifying the package
