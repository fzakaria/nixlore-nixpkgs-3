From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Openttd license & add myself as maintainer
Date: Wed, 30 Dec 2026 23:48:18 +0000
Message-ID: <608788.rc5104286259@nixpkgs.nixlore.dev>
In-Reply-To: <608788.patch.aea906c34b47@nixpkgs.nixlore.dev>
References: <608788@nixpkgs.nixlore.dev> <608788.patch.aea906c34b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608788#discussion_r5104286259
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230234818.DcLqbMwhrvoFBtnj264GQftjDgmDCvUHO6fRsodHHUc@z>

> diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
> @@ -187,8 +187,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        mit # src/3rdparty/fmt, src/3rdparty/nlohmann, src/3rdparty/opengl, src/3rdparty/openttd_social_integration_api
> +        boost # src/3rdparty/catch2
> +        unicodeTOU # src/3rdparty/icu
> +        OR
> +        [
> +          bsd2
> +          cc0
> +        ] # src/3rdparty/monocypher

Since you're inside a list at this point, you'll need parentheses here to make sure that `OR` actually gets called properly:
```suggestion
        (OR [
          bsd2
          cc0
        ]) # src/3rdparty/monocypher
```
Otherwise you'll end up passing the `OR` function itself and the nested list into the outer `AND` as 'licenses'.
