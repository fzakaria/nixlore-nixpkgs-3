From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elpi: 1.4.1 -> 1.6.0, and coq-elpi
Date: Thu, 08 Aug 2019 19:04:14 +0000
Message-ID: <66183.rc312197175@nixpkgs.nixlore.dev>
In-Reply-To: <66183.patch.0f65cc585095@nixpkgs.nixlore.dev>
References: <66183@nixpkgs.nixlore.dev> <66183.patch.0f65cc585095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66183#discussion_r312197175
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "coq-elpi";
> +    inherit (param) rev sha256;
> +  };
> +
> +  nativeBuildInputs = [ which ];
> +  buildInputs = [ coq coq.ocaml ] ++ (with coq.ocamlPackages; [ findlib elpi ]);
> +
> +  installFlags = "COQLIB=$(out)/lib/coq/${coq.coq-version}/";

```suggestion
  installFlags = "COQLIB=${placeholder "out"}/lib/coq/${coq.coq-version}/";
```
