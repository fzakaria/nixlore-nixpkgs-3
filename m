From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Thu, 16 May 2019 16:45:06 +0000
Message-ID: <61114.rc284800624@nixpkgs.nixlore.dev>
In-Reply-To: <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r284800624
X-GitHub-Login: zimbatm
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

What is the advantage of creating so much distance between the producer and the consumer of the gems.nix file?

Even the updater script could be moved into this folder so everything is co-located.
