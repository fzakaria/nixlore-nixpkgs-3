From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Mon, 25 Mar 2019 21:44:00 +0000
Message-ID: <58173.rc268864755@nixpkgs.nixlore.dev>
In-Reply-To: <58173.rc268862388@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev> <58173.rc268862388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#discussion_r268864755
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/brillo/default.nix b/pkgs/os-specific/linux/brillo/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +  makeFlags = [ "PREFIX=" "DESTDIR=$(out)"];
> +  nativeBuildInputs = [go-md2man which];
> +  buildFlags = [ "dist" ];
> +  installTargets = "install-dist";
> +
> +  postPatch = ''
> +    substituteInPlace contrib/90-brillo.rules --replace /bin/ ${coreutils}/bin/

I tried to stay very similar to the brightnessctl package, should this package be changed as well if I change this to use a patch instead of a command?
