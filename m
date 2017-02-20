From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Mon, 20 Feb 2017 21:50:08 +0000
Message-ID: <17106.rc102097776@nixpkgs.nixlore.dev>
In-Reply-To: <17106@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#discussion_r102097776
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs-server.nix b/nixos/modules/services/network-filesystems/openafs-server.nix
> @@ -0,0 +1,146 @@
> [...]
> +        example = literalExample ''
> +          [ { address = "10.0.0.3"; hostname = "afsdb.example.org"; } ]
> +        '';
> +      };
> +
> +      openafsPkgs = mkOption {
> +        type = types.package;
> +        default = config.boot.kernelPackages.openafs;

This, too, needs `defaultText`; derivations in general render poorly and cause lots of unnecessary work just to build the manual. It's unfortunate that it can't be handled better, but that's how it is right now.
