From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Sat, 10 Jun 2017 16:48:07 +0000
Message-ID: <20271.rc121261380@nixpkgs.nixlore.dev>
In-Reply-To: <20271.rc119984954@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev> <20271.rc119984954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271#discussion_r121261380
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1709.xml b/nixos/doc/manual/release-notes/rl-1709.xml
> @@ -89,6 +89,56 @@ rmdir /var/lib/ipfs/.ipfs
> [...]
> +services.xserver.windowManager.i3.enable = true;
> +</programlisting>
> +      Should be changed to:
> +<programlisting>
> +services.xserver.windowManager.select = [ "i3" ];
> +</programlisting>
> +      Note: This option is a list because it is possible to enable multiple window managers at the same time.
> +      If multiple window managers are set, the first in the list will become the default one.

Ok, only a sub-part of `mkOrder` is not implemented, which is a debatable part, about pushing down the ordering property.  Honestly, as opposed to `mkIf` and `mkOverride` it might be debatable to support `mkOrder` on an attribute set which is not an option definition, so I will add an assertion and see if people can come with a use-case which where this might matter.
