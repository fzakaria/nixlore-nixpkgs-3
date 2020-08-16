From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.genspio: init at 0.0.2 with dependencies
Date: Sun, 16 Aug 2020 09:28:38 +0000
Message-ID: <74820.rc471089167@nixpkgs.nixlore.dev>
In-Reply-To: <74820.patch.78c705feca91@nixpkgs.nixlore.dev>
References: <74820@nixpkgs.nixlore.dev> <74820.patch.78c705feca91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74820#discussion_r471089167
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sosa/default.nix b/pkgs/development/ocaml-modules/sosa/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, fetchFromGitHub, stdenv
> +, findlib, nonstd, ocaml, ocamlbuild
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "sosa";

```suggestion
  name = "ocaml${ocaml.version}-sosa-${version}";
```
