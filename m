From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] docker: 17.03.2-ce -> 17.06.0-ce
Date: Wed, 05 Jul 2017 12:33:44 +0000
Message-ID: <27137.rc125629770@nixpkgs.nixlore.dev>
In-Reply-To: <27137.patch.ec570448a036@nixpkgs.nixlore.dev>
References: <27137@nixpkgs.nixlore.dev> <27137.patch.ec570448a036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27137#discussion_r125629770
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -80,24 +80,41 @@ rec {
> [...]
> +      mkdir -p .gopath/src/github.com/docker/
> +	    ln -sf $PWD .gopath/src/github.com/docker/cli
> +      export GOPATH="$PWD/.gopath:$GOPATH"
> +      export GITCOMMIT="${rev}"
> +      export VERSION="${version}"
> +      source ./scripts/build/.variables
> +      export CGO_ENABLED=1
> +      go build -tags pkcs11 --ldflags "$LDFLAGS" github.com/docker/cli/cmd/docker

I am glad you did this, I hate figuring out GO things :D
