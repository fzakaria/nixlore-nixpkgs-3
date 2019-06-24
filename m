From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: init at 0.1.16
Date: Mon, 24 Jun 2019 23:52:43 +0000
Message-ID: <63738.rc296959176@nixpkgs.nixlore.dev>
In-Reply-To: <63738.rc296943345@nixpkgs.nixlore.dev>
References: <63738@nixpkgs.nixlore.dev> <63738.rc296943345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63738#discussion_r296959176
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/v/default.nix b/pkgs/development/compilers/v/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    };
> +
> +    buildInputs = [ glfw freetype curl ];
> +
> +    buildPhase = ''
> +        export HOME=`pwd`
> +        mkdir -p code/v
> +        cp -r `ls -A | grep -v "code"` code/v

Yes, home must be set, and there must be a code directory, in which the V directory goes that contains the files and sub-directories.
See: https://github.com/vlang/v/issues/457
That `cp` command copies everything but the `code` directory, is there a better command for this?
