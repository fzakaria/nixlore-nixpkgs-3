From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Tue, 07 Apr 2020 13:39:14 +0000
Message-ID: <84122.rc404816132@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r404816132
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -144,90 +148,93 @@ rec {
> [...]
> +        if x == null then "" else
> +          if isBool x then bool ind x else
> +            if isInt x then int ind x else
> +              if isString x then str ind x else
> +                if isList x then list ind x else
> +                  if isAttrs x then attrs ind x else
> +                    if isFloat x then float ind x else
> +                      abort "generators.toPlist: should never happen (v = ${v})";

Indentation is wrong, but got fixed in the newest commit of `nixpkgs-fmt`'s `nixpkgs-repository` branch
