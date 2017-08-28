From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Mon, 28 Aug 2017 19:08:32 +0000
Message-ID: <27688.rc135607131@nixpkgs.nixlore.dev>
In-Reply-To: <27688.patch.c1bed05e3417@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev> <27688.patch.c1bed05e3417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#discussion_r135607131
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -189,6 +223,30 @@ let
>          '';
>        };
>  
> +      ipv4Routes = mkOption {

I don't really like the extra `v` in `ipv[46]Routes` because the address options are just named `ip[46]`. Even without the `v`, the interface looks inconsistent to me because it is not clear that `ip[46]` is only for configuring addresses. No better idea how we should structure the `interfaceOpts` either.
