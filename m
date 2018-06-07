From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc update
Date: Thu, 07 Jun 2018 20:37:57 +0000
Message-ID: <41640.rc193881757@nixpkgs.nixlore.dev>
In-Reply-To: <41640.patch.09c7befed125@nixpkgs.nixlore.dev>
References: <41640@nixpkgs.nixlore.dev> <41640.patch.09c7befed125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41640#discussion_r193881757
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -130,11 +130,13 @@ in
> [...]
> -          outside of the Nix store. This isn't enabled by default for
> -          performance. It doesn't affect derivation hashes, so changing
> -          this option will not trigger a rebuild of packages.
> +          will set up automatically for each build. This prevents impurities
> +          in builds by disallowing access to dependencies outside of the Nix 
> +          store by using network and mount namespaces in a chroot environment. 
> +          This isn't enabled by default for possible performance penalties
> +          resulting form running in an isolated network and mount namespace.

This could be confusing since the build is not running slower due the fact it is running a different namespace.
Instead creating a sandbox takes time itself which is especially relevant if many short-running derivations (i.e creating a configuration file in NixOS) are build:

```
This is not enabled by default for performance reason due to the initial setup time of a sandbox for each build.
```
