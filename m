From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Nixpkgs support for Dhall
Date: Mon, 17 Feb 2020 00:20:03 +0000
Message-ID: <79900.rc379947325@nixpkgs.nixlore.dev>
In-Reply-To: <79900.rc379937695@nixpkgs.nixlore.dev>
References: <79900@nixpkgs.nixlore.dev> <79900.rc379937695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79900#discussion_r379947325
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dhall-packages.nix b/pkgs/top-level/dhall-packages.nix
> @@ -0,0 +1,28 @@
> [...]
> +, newScope
> +, overrides ? (self: super: {})
> +}:
> +
> +let
> +  packages = self:
> +    let
> +      callPackage = newScope self;

@Profpatsch: Actually, I was following how `pythonPackages` did things (which happens to be the same as `haskellPackages`)

I'm not exactly sure what alternative approach you are suggesting, but it sounds like you are recommending that I use `pkgs.callPackage` (with no scoping override).  I gave that a try and ran into the following issues:

* It's now more difficult for one Dhall package to depend upon another Dhall package

  ... since the non-overriden `callPackage` doesn't bring any Dhall packages in scope

* You lose the ability to override `buildDhallPackage`

  ... which is really useful, for the same reason that it's useful to override `pkgs.haskellPackage.mkDerivation`.  For example, you could globally override `buildDhallPackage` to set `source = true;` to build source distributions for Dhall packages

Or did I misunderstand what you are requesting?  Perhaps if you included a short code sample of what you had in mind it would be more clear
