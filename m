From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Mon, 05 Nov 2018 17:15:56 +0000
Message-ID: <49684.rc230836181@nixpkgs.nixlore.dev>
In-Reply-To: <49684.patch.742bce779350@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev> <49684.patch.742bce779350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#discussion_r230836181
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -0,0 +1,36 @@
> [...]
> +  checkPhase = ''
> +    runHook preCheck
> +    dune runtest -p ${pname}
> +    runHook postCheck
> +  '';
> +  installPhase = ''
> +    runHook preInstall
> +    ${dune.installPhase}

Just using `opaline` here directly is probably easier to read while
not adding significant complexity. It would also make it possible
to override it. It is also less surprising if anyone tries to override 
dunes `installPhase`.
Would it make sense to add `opaline` in `nativeBuildInputs` as well?

```suggestion
    ${opaline}/bin/opaline -prefix $out -libdir $OCAMLFIND_DESTDIR
```
