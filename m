From: "rixed" <rixed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lacaml: init at 11.0.3
Date: Wed, 27 Mar 2019 15:07:11 +0000
Message-ID: <57954.rc269612142@nixpkgs.nixlore.dev>
In-Reply-To: <57954.rc269603678@nixpkgs.nixlore.dev>
References: <57954@nixpkgs.nixlore.dev> <57954.rc269603678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57954#discussion_r269612142
X-GitHub-Login: rixed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lacaml/default.nix b/pkgs/development/ocaml-modules/lacaml/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "1aflg07cc9ak9mg1cr0qr368c9s141glwlarl5nhalf6hhq7ibcb";
> +  };
> +
> +  buildInputs =
> +    [ ocaml findlib dune base stdio liblapack blas ] ++
> +    stdenv.lib.optionals stdenv.isDarwin
> +      [ darwin.apple_sdk.frameworks.Accelerate ];
> +

I have a private nixpkgs with a package depending on lacaml, and I had to manually add -lblas in order to build it, or the build would fail with "-lblas: cannot find blas library". I then read a bit about propagatedBuildInputs, changed my local version of lacaml like this:

```
     sha256 = "1aflg07cc9ak9mg1cr0qr368c9s141glwlarl5nhalf6hhq7ibcb";
   };
 
-  buildInputs =
-    [ ocaml findlib dune base stdio liblapack blas ] ++
+  buildInputs = [ ocaml findlib dune base stdio ];
+  propagatedBuildInputs = [ liblapack blas ] ++
     stdenv.lib.optionals stdenv.isDarwin
       [ darwin.apple_sdk.frameworks.Accelerate ];
```

and it worked.
Note that my understanding of propagatedBuildInputs, esp. in the context of OCaml, is very limited.

Initially, I though the full path to the blas library would be recorded in the lacaml cmxa, but ocamlobjinfo reveals that only `-cclib -lblas` is recorded there, which prevent nix to automatically record the dependency, I guess.

Other packages (including zmq) seems to use propagatedBuildInputs, I guess for this reason.

Shall I open a PR for that change to lacaml?
