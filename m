From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Meta refactor
Date: Sun, 29 Jan 2017 20:55:48 +0000
Message-ID: <22277.rc98362956@nixpkgs.nixlore.dev>
In-Reply-To: <22277@nixpkgs.nixlore.dev>
References: <22277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22277#discussion_r98362956
X-GitHub-Login: Ericson2314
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

While we're at it, can we make this just the default arg for `pos`, rather than using `, pos ? null` and `if pos != null`?
