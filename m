From: "kazcw" <kazcw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocaml-sqlite3: 2.0.9 -> 5.0.1
Date: Wed, 08 Jan 2020 17:37:10 +0000
Message-ID: <77295.rc364355677@nixpkgs.nixlore.dev>
In-Reply-To: <77295.rc364352402@nixpkgs.nixlore.dev>
References: <77295@nixpkgs.nixlore.dev> <77295.rc364352402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77295#discussion_r364355677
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

`buildDunePackage` passes the `pname` given on to dune, but the `pname` of this package (`ocaml-sqlite3`) doesn't match what dune needs to hear (`sqlite3`). I don't know nix that well so I just copied some bits from `buildDune2Package` and modified them to give dune a different value from the `pname`. There might be a better way to do it?
