From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.7 -> 0.5.8
Date: Fri, 10 May 2019 13:23:52 +0000
Message-ID: <60539.rc282881561@nixpkgs.nixlore.dev>
In-Reply-To: <60539.patch.b5b38b1fd865@nixpkgs.nixlore.dev>
References: <60539@nixpkgs.nixlore.dev> <60539.patch.b5b38b1fd865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60539#discussion_r282881561
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -42,13 +40,33 @@ stdenv.mkDerivation {
> [...]
> +    pushd ..
> +    # IPC tests need aleth avaliable, so we disable it
> +    sed -i "s/IPC_ENABLED=true/IPC_ENABLED=false\nIPC_FLAGS=\"--no-ipc\"/" ./scripts/tests.sh
> +    for i in ./scripts/*.sh; do
> +      patchShebangs $i
> +    done
> +    for i in ./scripts/*.py; do
> +      patchShebangs $i

SC2086
