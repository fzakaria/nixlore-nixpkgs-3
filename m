From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Tue, 21 May 2019 08:11:13 +0000
Message-ID: <61114.rc285900214@nixpkgs.nixlore.dev>
In-Reply-To: <61114.rc284800624@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.rc284800624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r285900214
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/with-packages/default.nix b/pkgs/development/ruby-modules/with-packages/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  functions = import ../bundled-common/functions.nix { inherit lib gemConfig; };
> +
> +  gems = lib.mapAttrs (name: initialAttrs:
> +    let
> +      attrs = functions.applyGemConfigs ({ inherit ruby; gemName = name; } // initialAttrs);
> +    in
> +      buildRubyGem (functions.composeGemAttrs ruby gems name attrs)
> +  ) (import ../../../top-level/ruby-packages.nix);

For the `ruby-packages.nix` I follow the pattern of all the other languages that put them in `top-level`. I agree that it's a bit awkward to have them so separated, but I didn't really want to clutter the `top-level` directory with too much ruby specific stuff.
I can maybe invoke `update-ruby-packages` from the `/maintainers/scripts` and put the actual code in the `with-packages` directory. Again, I tried to be consistent with `update-python-packages` `update-luarocks-packages`.
