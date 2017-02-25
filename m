From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Adding a derivation for the 1.8 Go compiler
Date: Sat, 25 Feb 2017 18:41:04 +0000
Message-ID: <23122.rc103085058@nixpkgs.nixlore.dev>
In-Reply-To: <23122.patch.d753ba4b22f5@nixpkgs.nixlore.dev>
References: <23122@nixpkgs.nixlore.dev> <23122.patch.d753ba4b22f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23122#discussion_r103085058
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.8.nix b/pkgs/development/compilers/go/1.8.nix
> @@ -0,0 +1,168 @@
> [...]
> +  buildInputs = [ pcre ]
> +    ++ optionals stdenv.isLinux [ stdenv.glibc.out stdenv.glibc.static ];
> +  propagatedBuildInputs = optionals stdenv.isDarwin [ Security Foundation ];
> +
> +  hardeningDisable = [ "all" ];
> +
> +  preCheck = ''
> +    export TZ=UTC

I just realised that the go build doesn't have a checkPhase, adding it to `preInstall` might still fix the timezone issue in the tests.
