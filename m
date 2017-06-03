From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Overlays
Date: Sat, 03 Jun 2017 10:24:56 +0000
Message-ID: <26321.rc119984103@nixpkgs.nixlore.dev>
In-Reply-To: <26321.patch.e407ddb09bba@nixpkgs.nixlore.dev>
References: <26321@nixpkgs.nixlore.dev> <26321.patch.e407ddb09bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26321#discussion_r119984103
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -96,4 +96,68 @@ overridden and/or new packages.</para>
> [...]
> +</programlisting>
> +
> +If you create additional services, with the nixos module system, then you can reference your new set of modules like this:
> +
> +<programlisting>
> +{...}:
> +let
> +  ncpkgs = import ./nixcloud-pkgs.nix {};

If you want to use your overlay in NixOS, then you must list it in the `nixpkgs.overlays` attribute, and then any of the packages you listed there would appear in the `pkgs` attribute provided to NixOS modules as argument.

Importing another `<nixpkgs>` would be wrong for the same reasons listed in my previous comment.

I will also note, that this is the Nixpkgs documentation and not the NixOS documentation.  Thus this example should probably be moved to the NixOS documentation of overlays.
