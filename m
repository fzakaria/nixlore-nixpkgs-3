From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 01:53:27 +0000
Message-ID: <84122.rc405213117@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405213117
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -32,12 +31,12 @@ let
> [...]
> -    // lib.optionalAttrs (opt ? relatedPackages && opt.relatedPackages != []) { relatedPackages = genRelatedPackages opt.relatedPackages; }
> -   );
> +    (opt: transformOptions opt
> +      // lib.optionalAttrs (opt ? example) { example = substFunction opt.example; }
> +      // lib.optionalAttrs (opt ? default) { default = substFunction opt.default; }
> +      // lib.optionalAttrs (opt ? type) { type = substFunction opt.type; }
> +      // lib.optionalAttrs (opt ? relatedPackages && opt.relatedPackages != [ ]) { relatedPackages = genRelatedPackages opt.relatedPackages; }
> +    );

should the `//` get indented?
