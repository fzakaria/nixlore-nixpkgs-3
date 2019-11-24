From: "gamb" <gamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Sun, 24 Nov 2019 11:17:12 +0000
Message-ID: <73570.rc349917043@nixpkgs.nixlore.dev>
In-Reply-To: <73570.patch.542f4c577038@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev> <73570.patch.542f4c577038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#discussion_r349917043
X-GitHub-Login: gamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/bs-platform-62.nix b/pkgs/development/compilers/bs-platform/bs-platform-62.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  patchPhase = ''
> +    sed -i 's:./configure.py --bootstrap:python3.5 ./configure.py --bootstrap:' ./scripts/install.js
> +
> +    mkdir -p ./native/${ocaml-version}/bin
> +    for name in $(find ${ocaml}/bin -printf "%P\n");
> +    do
> +        ln -sf ${ocaml}/bin/$name ./native/${ocaml-version}/bin/$name

Think we could drop the for-loop as this can work as: `ln -sf ${ocaml}/bin/* ./native/${ocaml-version}/bin`
