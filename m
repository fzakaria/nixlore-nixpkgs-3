From: "gares" <gares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.hierarchy-builder: init at 0.9.0
Date: Thu, 02 Jul 2020 09:00:44 +0000
Message-ID: <82325.rc448855562@nixpkgs.nixlore.dev>
In-Reply-To: <82325.rc391042945@nixpkgs.nixlore.dev>
References: <82325@nixpkgs.nixlore.dev> <82325.rc391042945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82325#discussion_r448855562
X-GitHub-Login: gares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "math-comp";
> +    repo = "hierarchy-builder";
> +    inherit (param) rev sha256;
> +  };
> +
> +  nativeBuildInputs = [ which ];
> +  buildInputs = [ coq coq.ocaml coq.ocamlPackages.elpi coq-elpi ];

Maybe I'm just pessimistic, but if it is not enforced upstream the fact that .vo files works is just a miracle and you should not rely on it.

For the cmxs, the thing is that OCaml does not really has an ABI to check, they take the md5 of the file. So any change to any Coq module (like Vernacextend, and even if the mli does not change) makes object files compiled against the old version not load/link against the new version. If you don't compile everything with -opaque (which is not the default, for example, in release mode for dune projects) then you get cross-module inlining, so it is really unsound to load code compiled against an old version of a module (you may have inlined in the object file some code belonging to the old version of the other module).

Hope it helps
