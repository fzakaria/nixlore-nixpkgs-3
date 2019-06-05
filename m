From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-jsonnet: init at v0.13.0
Date: Wed, 05 Jun 2019 13:27:37 +0000
Message-ID: <60529.rc290736728@nixpkgs.nixlore.dev>
In-Reply-To: <60529.rc281678022@nixpkgs.nixlore.dev>
References: <60529@nixpkgs.nixlore.dev> <60529.rc281678022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60529#discussion_r290736728
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go-jsonnet/default.nix b/pkgs/development/compilers/go-jsonnet/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # cd $GOPATH/src/github.com/google/go-jsonnet
> +  # git checkout <version>
> +  # dep init
> +  # dep2nix
> +  goDeps = ./deps.nix;
> +
> +  src = fetchFromGitHub {
> +    inherit rev;

Whoops, this is applicable now. Need to tweak once more.
