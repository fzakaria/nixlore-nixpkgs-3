From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pandoc-emphasize-code: mark as not broken
Date: Mon, 28 Oct 2019 22:29:00 +0000
Message-ID: <72200.rc339821681@nixpkgs.nixlore.dev>
In-Reply-To: <72200.patch.86a4c9b10721@nixpkgs.nixlore.dev>
References: <72200@nixpkgs.nixlore.dev> <72200.patch.86a4c9b10721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72200#discussion_r339821681
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -174688,7 +174688,6 @@ self: {
>         description = "A Pandoc filter for emphasizing code in fenced blocks";
>         license = stdenv.lib.licenses.mpl20;
>         hydraPlatforms = stdenv.lib.platforms.none;

You'll also need to delete this line, otherwise hydra won't build this package.

```suggestion
```
