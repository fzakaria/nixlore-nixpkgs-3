From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpssh: init at 1.3.3
Date: Wed, 05 Jun 2019 09:27:49 +0000
Message-ID: <62662.rc290652973@nixpkgs.nixlore.dev>
In-Reply-To: <62662.patch.e6980dce6d64@nixpkgs.nixlore.dev>
References: <62662@nixpkgs.nixlore.dev> <62662.patch.e6980dce6d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62662#discussion_r290652973
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mpssh/default.nix b/pkgs/tools/networking/mpssh/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = pname;
> +    owner = "ndenev";
> +  };
> +
> +  buildInputs = [ openssh ];
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace /usr/local $out

You can use `"BIN=${placeholder "out"}/bin"` in `makeFlags`.

https://github.com/ndenev/mpssh/blob/6c577ee51e9ec7196c8ddc34768baeba317af8b5/Makefile#L8
