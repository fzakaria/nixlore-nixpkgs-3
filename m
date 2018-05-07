From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Mon, 07 May 2018 09:37:12 +0000
Message-ID: <39482.rc186374902@nixpkgs.nixlore.dev>
In-Reply-To: <39482.patch.6ba3b2f962de@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.patch.6ba3b2f962de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r186374902
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/meguca/default.nix b/pkgs/servers/meguca/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [ go nodejs ffmpeg-full graphicsmagick ghostscript emscripten ];
> +
> +  buildPhase = ''
> +    mkdir -p $PWD/.home/go
> +    export HOME=$PWD/.home
> +    export GOPATH=$HOME/go
> +    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
> +    export GIT_SSL_CAINFO=$SSL_CERT_FILE

Sorry but depending on network access is a problem for inclusion in nixpkgs, since our continuous integration system will not build those packages.
