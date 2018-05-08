From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Tue, 08 May 2018 01:25:12 +0000
Message-ID: <39482.rc186595753@nixpkgs.nixlore.dev>
In-Reply-To: <39482.rc186374902@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.rc186374902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r186595753
X-GitHub-Login: ghost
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

It's interesting that the darwin version built.
Is there anything I can do about this?
Do I have to redo the entire `make` process manually or is there an easier way to make this more nix-friendly?
As far as I could tell, there were never any problems with the nodejs stuff, I think it was always the Go portion that it was getting stuck on, trying to `git clone`.
