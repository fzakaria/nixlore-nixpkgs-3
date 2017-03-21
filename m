From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added option and description for nix store auto-optimisation.
Date: Tue, 21 Mar 2017 11:56:44 +0000
Message-ID: <24134.rc107135587@nixpkgs.nixlore.dev>
In-Reply-To: <24134.patch.68c6d90417c5@nixpkgs.nixlore.dev>
References: <24134@nixpkgs.nixlore.dev> <24134.patch.68c6d90417c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24134#discussion_r107135587
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -46,6 +46,7 @@ let
>          binary-caches = ${toString cfg.binaryCaches}
>          trusted-binary-caches = ${toString cfg.trustedBinaryCaches}
>          binary-cache-public-keys = ${toString cfg.binaryCachePublicKeys}
> +        auto-optimise-store = ${toString cfg.autoOptimiseStore}

This causes nixops deploy to fail:

```
gitlab............> error: configuration option ‘auto-optimise-store’ should be either ‘true’ or ‘false’, not ‘’
gitlab............> error: configuration option ‘auto-optimise-store’ should be either ‘true’ or ‘false’, not ‘’
gitlab............> unable to connect to ‘root@git.mayflower.de’; falling back to old closure copying method
gitlab............> error: configuration option ‘auto-optimise-store’ should be either ‘true’ or ‘false’, not ‘’
gitlab............> Died at /nix/store/pjk50qzcs5n3x43q8hb4556g4xm22rr3-nix-1.11.7/lib/perl5/site_perl/5.22.2/x86_64-linux-thread-multi/Nix/CopyClosure.pm line 100.
```

I have a fix that I will push in a few minutes.
