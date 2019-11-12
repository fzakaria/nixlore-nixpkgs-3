From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotenv: fix broken package
Date: Tue, 12 Nov 2019 13:44:22 +0000
Message-ID: <73256.rc345211202@nixpkgs.nixlore.dev>
In-Reply-To: <73256.patch.21019724ebdc@nixpkgs.nixlore.dev>
References: <73256@nixpkgs.nixlore.dev> <73256.patch.21019724ebdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73256#discussion_r345211202
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -275,6 +275,7 @@ self: super: {
>    dlist = dontCheck super.dlist;
>    docopt = dontCheck super.docopt;                      # http://hydra.cryp.to/build/499172/log/raw
>    dom-selector = dontCheck super.dom-selector;          # http://hydra.cryp.to/build/497670/log/raw
> +  dotenv = dontCheck super.dotenv;

This should be fixed with a more recent version of `dotenv`, right?  Could you add a comment here stating that, so that the nixpkgs maintainers know when we can remove this line?
