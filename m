From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Meta refactor
Date: Sun, 29 Jan 2017 21:06:51 +0000
Message-ID: <22277.rc98363216@nixpkgs.nixlore.dev>
In-Reply-To: <22277.rc98362973@nixpkgs.nixlore.dev>
References: <22277@nixpkgs.nixlore.dev> <22277.rc98362973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22277#discussion_r98363216
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -244,37 +164,20 @@ let
> [...]
> -      # should be made available to Nix expressions using the
> -      # derivation (e.g., in assertions).
> -      passthru);
> +        } else { }));
> +    in
> +
> +      lib.addPassthru
> +        (derivation

No, the other argument is for `addPassthru`, and `derivation` takes a single argument only.
