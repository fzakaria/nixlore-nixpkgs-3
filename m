From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] ns-3: init at 28.0
Date: Fri, 10 Nov 2017 11:22:03 +0000
Message-ID: <31346.rc150211507@nixpkgs.nixlore.dev>
In-Reply-To: <31346.rc149329367@nixpkgs.nixlore.dev>
References: <31346@nixpkgs.nixlore.dev> <31346.rc149329367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31346#discussion_r150211507
X-GitHub-Login: Mic92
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

I personally use a nixpkgs checkout instead of channels: http://anderspapitto.com/posts/2015-11-01-nixos-with-local-nixpkgs-checkout.html
