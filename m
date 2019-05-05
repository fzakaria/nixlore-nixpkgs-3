From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-jsonnet: init at v0.13.0
Date: Sun, 05 May 2019 06:58:32 +0000
Message-ID: <60529.rc281007364@nixpkgs.nixlore.dev>
In-Reply-To: <60529.patch.e3e32c202814@nixpkgs.nixlore.dev>
References: <60529@nixpkgs.nixlore.dev> <60529.patch.e3e32c202814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60529#discussion_r281007364
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go-jsonnet/default.nix b/pkgs/development/compilers/go-jsonnet/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  # go get -u github.com/google/go-jsonnet
> +  # cd $GOPATH/src/github.com/google/go-jsonnet
> +  # git checkout <version>
> +  # dep init
> +  # dep2nix
> +  goDeps = ./deps.nix;
> +
> +  src = fetchgit {

Could you please use `fetchFromGithub` instead.
