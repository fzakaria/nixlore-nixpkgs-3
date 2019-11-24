From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Sun, 24 Nov 2019 09:51:08 +0000
Message-ID: <73570.rc349913086@nixpkgs.nixlore.dev>
In-Reply-To: <73570.patch.542f4c577038@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev> <73570.patch.542f4c577038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#discussion_r349913086
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/bs-platform-62.nix b/pkgs/development/compilers/bs-platform/bs-platform-62.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mkdir -p ./native/${ocaml-version}/bin
> +    for name in $(find ${ocaml}/bin -printf "%P\n");
> +    do
> +        ln -sf ${ocaml}/bin/$name ./native/${ocaml-version}/bin/$name
> +    done
> +
> +    rm -f vendor/ninja/snapshot/ninja.linux
> +    cp ${ninja}/bin/ninja vendor/ninja/snapshot/ninja.linux

this is the uglieast part as it seesm to be linux specific. That's being said build succeeds and binaries work even on macos
