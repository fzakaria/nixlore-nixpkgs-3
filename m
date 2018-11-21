From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Wed, 21 Nov 2018 14:19:53 +0000
Message-ID: <50316.rc235404474@nixpkgs.nixlore.dev>
In-Reply-To: <50316.rc235372050@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev> <50316.rc235372050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#discussion_r235404474
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
> @@ -211,15 +211,76 @@
> [...]
> +      would interfere sssd in unpredictable ways as well.Because we're using nscd
> +      not for caching, but for convincing glibc to find NSS modules in the
> +      nix store instead of an absolute path, we have decided to disable
> +      caching globally now, as it's usually not the behaviour the user wants
> +      and can lead to surprising behaviour.
> +      Furthermore, negative caching of host lookups is also disabled now by
> +      default. This should fix the issue of dns lookups failing in the
> +      presence of an unreliable network.

Either way this shouldn't be backported because it could have significant performance implications.
