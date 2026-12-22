From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] ocamlPackages: enable strictDeps/structuredAttrs for mkDerivation
Date: Tue, 22 Dec 2026 19:59:40 +0000
Message-ID: <605990.rc5023143280@nixpkgs.nixlore.dev>
In-Reply-To: <605990.patch.1ea4f966e6c1@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev> <605990.patch.1ea4f966e6c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990#discussion_r5023143280
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlscript/default.nix b/pkgs/development/tools/ocaml/ocamlscript/default.nix
> @@ -29,13 +32,15 @@ stdenv.mkDerivation rec {
> [...]
> -    inherit (src.meta) homepage;
> +    inherit (finalAttrs.src.meta) homepage;
>      license = lib.licenses.boost;
>      inherit (ocaml.meta) platforms;
>      description = "Natively-compiled OCaml scripts";
>      maintainers = [ lib.maintainers.vbgl ];
>      mainProgram = "ocamlscript";
>      broken = !(lib.versionAtLeast ocaml.version "4.08");

```suggestion
```
