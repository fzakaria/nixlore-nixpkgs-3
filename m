From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elpi: 1.4.1 -> 1.6.0, and coq-elpi
Date: Thu, 08 Aug 2019 19:01:11 +0000
Message-ID: <66183.rc312196055@nixpkgs.nixlore.dev>
In-Reply-To: <66183.patch.0f65cc585095@nixpkgs.nixlore.dev>
References: <66183@nixpkgs.nixlore.dev> <66183.patch.0f65cc585095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66183#discussion_r312196055
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [ coq coq.ocaml ] ++ (with coq.ocamlPackages; [ findlib elpi ]);
> +
> +  installFlags = "COQLIB=$(out)/lib/coq/${coq.coq-version}/";
> +
> +  meta = {
> +    description = "Coq plugin embedding ELPI.";
> +    maintainers = [ stdenv.lib.maintainers.cohencyril ];
> +    license = stdenv.lib.licenses.lgpl21;

```suggestion
    license = licenses.lgpl21;
```
