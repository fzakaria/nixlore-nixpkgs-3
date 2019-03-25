From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Mon, 25 Mar 2019 21:52:43 +0000
Message-ID: <58173.rc268867833@nixpkgs.nixlore.dev>
In-Reply-To: <58173.rc268862388@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev> <58173.rc268862388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#discussion_r268867833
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

Yeah, we have a ton of `substitute`s that do not do anything in the tree and we should work on eliminating them. There is no hurry, though.
