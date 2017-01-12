From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: 2016 -> 2016-1
Date: Thu, 12 Jan 2017 14:58:21 +0000
Message-ID: <21819.rc95807921@nixpkgs.nixlore.dev>
In-Reply-To: <21819.rc95732544@nixpkgs.nixlore.dev>
References: <21819@nixpkgs.nixlore.dev> <21819.rc95732544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21819#discussion_r95807921
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -42,7 +41,14 @@ stdenv.mkDerivation {
>        --replace '$POLYML_HOME/$PLATFORM/polyml' ${polyml}/bin/poly
>      substituteInPlace lib/scripts/run-polyml* lib/scripts/polyml-version \
>        --replace '$ML_HOME/poly' ${polyml}/bin/poly
> -  '';
> +    substituteInPlace contrib/z3*/etc/settings \
> +      --replace '$Z3_HOME/z3' '${z3}/bin/z3'
> +    '' + (if ! stdenv.isLinux then "" else ''
> +    arch=${if stdenv.system == "x86_64-linux" then "x86_64-linux" else "x86-linux"}

Yes. Given `lemma "[a] = [b] ⟹ a = b"` sledgehammer reports

```
Proof found... 
"z3": Try this: by simp (1 ms) 
"cvc4": Try this: by simp (1 ms) 
"e": Try this: by simp (1 ms) 
 "spass": Try this: by simp (1 ms)
```
