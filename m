From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Mon, 05 Nov 2018 11:41:31 +0000
Message-ID: <49684.rc230720625@nixpkgs.nixlore.dev>
In-Reply-To: <49684.patch.742bce779350@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev> <49684.patch.742bce779350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#discussion_r230720625
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -0,0 +1,24 @@
> [...]
> +   ! stdenv.lib.versionAtLeast ocaml.version args.minimumOCamlVersion
> +then throw "${pname}-${version} is not available for OCaml ${ocaml.version}"
> +else
> +
> +stdenv.mkDerivation ({
> +
> +  buildPhase = "dune build -p ${pname}";
> +  checkPhase = "dune runtest -p ${pname}";

```suggestion
  checkPhase = ''
    runHook preCheck
    dune runtest -p ${pname}
    runHook postCheck
  '';
```
