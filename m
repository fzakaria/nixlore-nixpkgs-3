From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Mon, 30 Jul 2018 05:19:10 +0000
Message-ID: <44148.rc206016859@nixpkgs.nixlore.dev>
In-Reply-To: <44148.rc205969918@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev> <44148.rc205969918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#discussion_r206016859
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/javacard-devkit/default.nix b/pkgs/development/compilers/javacard-devkit/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    name = "java_card_kit-${underscoreVersion}-linux.zip";
> +    url = downloadUrl;
> +    sha256 = "1rzkw8izqq73ifvyp937wnjjc40a40drc4zsm0l1s6jyv3d7agb2";
> +  };
> +
> +  nativeBuildInputs = [ unzip makeWrapper ];
> +
> +  unpackPhase = "true";

Thanks, didn't know about the `sourceRoot = "."` trick!
