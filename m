From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Mon, 29 Oct 2018 09:56:36 +0000
Message-ID: <49228.rc228859491@nixpkgs.nixlore.dev>
In-Reply-To: <49228.rc228766338@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.rc228766338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228859491
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
> @@ -0,0 +1,226 @@
> [...]
> +      };
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.rss2email;
> +        defaultText = "pkgs.rss2email";
> +        description = "The rss2email package to use.";
> +      };

I'd rather introduce this option when an actual need for it arises then. Upon a quick count, there's about 600 service modules in NixOS, and about 120 of them have a `package` option. If all of them would also introduce such an option, this would slow down evaluation quite a bit.

The 3 uses I see for a package option are:
- There are alternate packages you would want to use and being able to use different packages is an integral part of the module. Having an option makes this possibility discoverable. `postgresql` is such an example
- Using an overlay for it would require a lot of rebuilds, because overlays not only change the package the service uses, but all the other parts of the system as well. `curl` would be such an example (don't know of an example for a service though).
- Using an overlay for it would change some other part of the system you don't want to change. E.g. 2 services that need the same package but different versions of it. An overlay couldn't change just one of them.
