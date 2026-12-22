From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] ocamlPackages: enable strictDeps/structuredAttrs for mkDerivation
Date: Tue, 22 Dec 2026 19:55:32 +0000
Message-ID: <605990.rc5023097005@nixpkgs.nixlore.dev>
In-Reply-To: <605990.patch.f889b3d27056@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev> <605990.patch.f889b3d27056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990#discussion_r5023097005
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/expat/default.nix b/pkgs/development/ocaml-modules/expat/default.nix
> @@ -37,12 +37,14 @@ stdenv.mkDerivation rec {
> [...]
>    meta = {
>      description = "OCaml wrapper for the Expat XML parsing library";
>      license = lib.licenses.mit;
>      maintainers = [ lib.maintainers.vbgl ];
> -    inherit (src.meta) homepage;
> +    inherit (finalAttrs.src.meta) homepage;
>      inherit (ocaml.meta) platforms;
>      broken = !(lib.versionAtLeast ocaml.version "4.02");

```suggestion
```
