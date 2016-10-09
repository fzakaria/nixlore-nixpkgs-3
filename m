From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bspwm-unstable: init at 2016-09-30
Date: Sun, 09 Oct 2016 15:25:54 +0000
Message-ID: <19347.rc82524596@nixpkgs.nixlore.dev>
In-Reply-To: <19347.rc82502361@nixpkgs.nixlore.dev>
References: <19347@nixpkgs.nixlore.dev> <19347.rc82502361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19347#discussion_r82524596
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/bspwm/git.nix b/pkgs/applications/window-managers/bspwm/git.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  installPhase = ''
> +    make PREFIX=$out install
> +  '';
> +
> +  meta = {
> +    description = "A tiling window manager based on binary space partitioning (git version)";
> +    homepage = http://github.com/baskerville/bspwm;

Hey @cedeel, if I understand that correctly you're looking for some sort of documentation how `inherit` works (if not [my answer on your other PR](https://github.com/NixOS/nixpkgs/pull/19350#issuecomment-252435967) should already cover that).

You can find a chapter about the [Nix Expression Language](http://nixos.org/nix/manual/#ch-expression-language) in the [Nix manual](http://nixos.org/nix/manual/) which includes a section about [Inheriting attributes](http://nixos.org/nix/manual/#idm140737318140176) :wink:
There's also [A tour of Nix](https://nixcloud.io/tour/) which helped me a lot (I'm still new to Nix as well :smile: ).
