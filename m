From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] ns-3: init at 28.0
Date: Tue, 07 Nov 2017 11:28:34 +0000
Message-ID: <31346.rc149340017@nixpkgs.nixlore.dev>
In-Reply-To: <31346.rc149329367@nixpkgs.nixlore.dev>
References: <31346@nixpkgs.nixlore.dev> <31346.rc149329367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31346#discussion_r149340017
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns3/default.nix b/pkgs/development/libraries/science/networking/ns3/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +# --enable-tests
> +, withTests ? true
> +, generateBindings ? false
> +
> +# All modules can be enabled by choosing 'all_modules'.
> +# included here the DCE mandatory ones
> +, modules ? [ "core" "network" "internet" "point-to-point"]
> +, pkgs

you already warned me on that for other PRs. Sorry. I used to start writing the packages  from the overlay, hence the pkgs remaining from "super.pkgs" which I forgot to remove. It's more convenient then writing `callPackage ../ns3 { inherit (super.pkgs) gcc6 python castxml }`. In fact I am curious how people create their package while waiting for a merge. If I add it to nixpkgs, then I lose the package once switching  to another branch so it's hard to develop several packages at the same time.
