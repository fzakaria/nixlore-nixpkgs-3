From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Tue, 08 May 2018 06:16:59 +0000
Message-ID: <39482.rc186626053@nixpkgs.nixlore.dev>
In-Reply-To: <39482.rc186374902@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.rc186374902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r186626053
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

You should be able to build the server part with go2nix. It does not look like the project adds anything special to it. Be aware that you also need to run `go generate`: https://github.com/bakape/meguca/blob/master/Makefile#L63

However you will also need to build the client part, which will also run `npm install`: https://github.com/bakape/meguca/blob/master/Makefile#L31
