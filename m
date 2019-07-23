From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-generate: init at 0.3.0
Date: Tue, 23 Jul 2019 07:11:20 +0000
Message-ID: <64245.rc306159170@nixpkgs.nixlore.dev>
In-Reply-To: <64245.patch.02d79ced9016@nixpkgs.nixlore.dev>
References: <64245@nixpkgs.nixlore.dev> <64245.patch.02d79ced9016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64245#discussion_r306159170
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-generate/default.nix b/pkgs/development/tools/rust/cargo-generate/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildInputs = [ openssl libiconv curl ]
> +    ++ stdenv.lib.optional stdenv.isDarwin Security;
> +
> +  # Tests depend on a valid git configuration.
> +  # Rather than doing some crazy hack and adding additional dependencies
> +  # we simply avoid them completely.
> +  doCheck = false;

Maybe try
```
preCheck = ''
  export GIT_COMMITTER_NAME=nixbld
  export EMAIL=nixbld@localhost
  export GIT_COMMITTER_DATE=$SOURCE_DATE_EPOCH
'';
```
