From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: init at 0.1.16
Date: Mon, 24 Jun 2019 22:37:33 +0000
Message-ID: <63738.rc296943345@nixpkgs.nixlore.dev>
In-Reply-To: <63738.r253692316@nixpkgs.nixlore.dev>
References: <63738@nixpkgs.nixlore.dev> <63738.r253692316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63738#discussion_r296943345
X-GitHub-Login: JohnAZoidberg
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

Do you need to create a new directory? Their README recommends to build in the `compiler` subdirectory. You could use `sourceRoot` to go there.
Especially this line looks  quite complicated at first glance (If you use `mv` you don't need `grep -v`, I think)
