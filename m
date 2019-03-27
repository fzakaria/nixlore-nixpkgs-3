From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chafa: init at 1.0.1
Date: Wed, 27 Mar 2019 04:14:47 +0000
Message-ID: <58422.rc269400152@nixpkgs.nixlore.dev>
In-Reply-To: <58422.patch.f6d83c2ef9fd@nixpkgs.nixlore.dev>
References: <58422@nixpkgs.nixlore.dev> <58422.patch.f6d83c2ef9fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58422#discussion_r269400152
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/chafa/default.nix b/pkgs/tools/misc/chafa/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hpjansson";
> +    repo = "chafa";
> +    rev = "${version}";
> +    sha256 = "1i1cnzmb12pxldc7y4q1xdmybv9xkhzrjyhdvmk3qsn02p859q04";
> +  };
> +
> +  buildInputs = [ autoconf automake libtool pkgconfig makeWrapper gtk-doc glib imagemagick which ];

Everything except `glib` and `imagemagick` should be in `nativeBuildInputs`, because it's only used during the build. And `makeWrapper` doesn't seem to be used.
