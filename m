From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Sat, 03 Jun 2017 11:28:01 +0000
Message-ID: <20271.rc119984954@nixpkgs.nixlore.dev>
In-Reply-To: <20271.patch.21d1dc7c5d70@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev> <20271.patch.21d1dc7c5d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271#discussion_r119984954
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

Unfortunately, there no ordering of elements guaranteed in NixOS, as the result of a merge can be whatever.
If the following 2 modules are merged, you have no idea how that are going to be merged.

```nix
{ services.xserver.desktopManager.select = [ "plasma5" ]; }
```
```nix
{ services.xserver.desktopManager.select = [ "gnome3" ]; }
```

Previously we had `mkOrder` properties with `mkBefore` and `mkAfter`, but these got replaced by a TODO in modules.nix.
