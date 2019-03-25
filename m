From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Mon, 25 Mar 2019 23:22:55 +0000
Message-ID: <58173.rc268892552@nixpkgs.nixlore.dev>
In-Reply-To: <58173.rc268862388@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev> <58173.rc268862388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#discussion_r268892552
X-GitHub-Login: jtojnar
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

Here is an example: https://github.com/NixOS/nixpkgs/blob/749c0a9c16e4ab6cee82884e949eb9fac93f6261/pkgs/applications/backup/deja-dup/default.nix#L20-L24
