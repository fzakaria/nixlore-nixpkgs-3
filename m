From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Wed, 21 Nov 2018 14:39:27 +0000
Message-ID: <50316.rc235412151@nixpkgs.nixlore.dev>
In-Reply-To: <50316.rc235372050@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev> <50316.rc235372050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#discussion_r235412151
X-GitHub-Login: Mic92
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

It should be still disabled if resolved is enabled, because that one is not affected by `resolfconf` and caches hosts itself. Caching users/groups in the presence of systemd's Dynamic User is still a problem not solved by your revert.
