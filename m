From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Mon, 22 Jan 2018 23:38:57 +0000
Message-ID: <34167.rc163104197@nixpkgs.nixlore.dev>
In-Reply-To: <34167.rc163097637@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev> <34167.rc163097637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#discussion_r163104197
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = name;
> +    sha256 = "14g7fiv9n7m03djwz1pp5034pffi87ssvss9bc1q8vq0ksn23vrw";
> +  };
> +
> +  buildInputs = [
> +    distutils_extra
> +    setuptools-git
> +    intltool

`slop` is an optional runtime dependency and is not required for normal operation. (Even "install dependencies" command for Ubuntu/Debian does not list it.)

As for `nativeBuildInputs`, I agree. (Developed the expression on top of the stable channel and it does not feature `nativeBuildInputs` as a separate argument in `mk-python-derivation` yet.)
