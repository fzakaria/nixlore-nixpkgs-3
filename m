From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Meta refactor
Date: Sun, 29 Jan 2017 21:14:17 +0000
Message-ID: <22277.rc98363407@nixpkgs.nixlore.dev>
In-Reply-To: <22277.rc98362956@nixpkgs.nixlore.dev>
References: <22277@nixpkgs.nixlore.dev> <22277.rc98362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22277#discussion_r98363407
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -184,15 +81,38 @@ let
> [...]
> -    in
> -
> -      # Throw an error if trying to evaluate an non-valid derivation
> -      assert let v = checkValidity attrs;
> -             in if !v.valid
> -               then throwEvalHelp (removeAttrs v ["valid"])
> -               else true;
> +      pos' =

Sounds good; pushed.
