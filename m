From: "kazcw" <kazcw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocaml-sqlite3: 2.0.9 -> 5.0.1
Date: Wed, 08 Jan 2020 17:52:38 +0000
Message-ID: <77295.rc364362287@nixpkgs.nixlore.dev>
In-Reply-To: <77295.rc364352402@nixpkgs.nixlore.dev>
References: <77295@nixpkgs.nixlore.dev> <77295.rc364352402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77295#discussion_r364362287
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sqlite3/default.nix b/pkgs/development/ocaml-modules/sqlite3/default.nix
> @@ -1,18 +1,27 @@
> [...]
> +    dune build -p sqlite3
> +    runHook postBuild
> +  '';
> +  installPhase = ''
> +    runHook preInstall
> +    ${opaline}/bin/opaline -prefix $out -libdir $OCAMLFIND_DESTDIR
> +    runHook postInstall
> +  '';

Ah, I was thinking the `pname` was affecting the name of the package in nix.
