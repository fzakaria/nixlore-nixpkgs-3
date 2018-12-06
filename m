From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] podman: init at 1.0.0
Date: Thu, 06 Dec 2018 17:43:54 +0000
Message-ID: <51627.rc239548170@nixpkgs.nixlore.dev>
In-Reply-To: <51627.patch.de5fd9e61104@nixpkgs.nixlore.dev>
References: <51627@nixpkgs.nixlore.dev> <51627.patch.de5fd9e61104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51627#discussion_r239548170
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    ln -sf $PWD .gopath/src/github.com/containers/libpod
> +    ln -sf $PWD/vendor/github.com/varlink .gopath/src/github.com/varlink
> +    export GOPATH="$PWD/.gopath:$GOPATH"
> +    make binaries
> +    '';
> +
> +    installPhase = ''
> +    install -Dm755 bin/podman $out/bin/podman

Indentation
