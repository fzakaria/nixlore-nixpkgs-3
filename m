From: "dsferruzza" <dsferruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veracrypt: init at 1.19
Date: Wed, 29 Mar 2017 19:01:05 +0000
Message-ID: <24424.rc108759961@nixpkgs.nixlore.dev>
In-Reply-To: <24424.rc108558610@nixpkgs.nixlore.dev>
References: <24424@nixpkgs.nixlore.dev> <24424.rc108558610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24424#discussion_r108759961
X-GitHub-Login: dsferruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/veracrypt/default.nix b/pkgs/applications/misc/veracrypt/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  unpackPhase =
> +    ''
> +      gunzip -c $src > src.tar
> +      tar xf src.tar
> +      cd Vera*/src
> +    '';
> +
> +  buildInputs = [ pkgconfig fuse devicemapper wxGTK30 nasm makeself ];

Done!
