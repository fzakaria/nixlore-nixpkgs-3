From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: default `nix.useSandbox` to `true`.
Date: Sun, 29 Jul 2018 14:41:26 +0000
Message-ID: <44190.rc205976527@nixpkgs.nixlore.dev>
In-Reply-To: <44190.patch.4f6df27aee0a@nixpkgs.nixlore.dev>
References: <44190@nixpkgs.nixlore.dev> <44190.patch.4f6df27aee0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44190#discussion_r205976527
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -127,16 +127,16 @@ in
> [...]
>            will set up automatically for each build. This prevents impurities
>            in builds by disallowing access to dependencies outside of the Nix
>            store by using network and mount namespaces in a chroot environment.
> -          This isn't enabled by default for possible performance impacts due to
> -          the initial setup time of a sandbox for each build. It doesn't affect
> -          derivation hashes, so changing this option will not trigger a rebuild
> -          of packages.
> +          This is enabled by default even thought it has a possible performance

s/thought/though/ :-)
