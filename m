From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Overlays
Date: Mon, 05 Jun 2017 09:23:02 +0000
Message-ID: <26321.rc120071724@nixpkgs.nixlore.dev>
In-Reply-To: <26321.rc119984103@nixpkgs.nixlore.dev>
References: <26321@nixpkgs.nixlore.dev> <26321.rc119984103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26321#discussion_r120071724
X-GitHub-Login: Mic92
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

If I add overlays to global `nixpkgs.overlays`, they are not available by in my user environment. Is this intended?
