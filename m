From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Wed, 25 Apr 2018 13:34:29 +0000
Message-ID: <39482.rc184060088@nixpkgs.nixlore.dev>
In-Reply-To: <39482.patch.6ba3b2f962de@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.patch.6ba3b2f962de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r184060088
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/meguca/default.nix b/pkgs/servers/meguca/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [ go nodejs ffmpeg graphicsmagick ghostscript ];
> +
> +  preBuild = ''
> +    mkdir -p $PWD/.home/go
> +    export HOME=$PWD/.home
> +    export GOPATH=$HOME/go
> +    export GIT_SSL_CAINFO=/etc/ssl/certs/ca-certificates.crt
> +    export SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt

I'd like especially if someone could tell me a better way to do this.
I'm not familiar with `buildGoPackage` and couldn't find a way to make it work with the way meguca's build flow goes.
