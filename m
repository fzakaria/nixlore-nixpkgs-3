From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: init at 0.1.16
Date: Tue, 25 Jun 2019 20:33:33 +0000
Message-ID: <63738.rc297380792@nixpkgs.nixlore.dev>
In-Reply-To: <63738.rc296943345@nixpkgs.nixlore.dev>
References: <63738@nixpkgs.nixlore.dev> <63738.rc296943345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63738#discussion_r297380792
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

No need for code directory anymore.
