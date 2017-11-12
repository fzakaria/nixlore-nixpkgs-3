From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] braincurses: init at 1.1.0
Date: Sun, 12 Nov 2017 14:21:47 +0000
Message-ID: <31562.rc150412010@nixpkgs.nixlore.dev>
In-Reply-To: <31562.patch.ebd064b76142@nixpkgs.nixlore.dev>
References: <31562@nixpkgs.nixlore.dev> <31562.patch.ebd064b76142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31562#discussion_r150412010
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/braincurses/default.nix b/pkgs/games/braincurses/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "0gpny9wrb0zj3lr7iarlgn9j4367awj09v3hhxz9r9a6yhk4anf5";
> +  };
> +
> +  buildInputs = [ ncurses ];
> +
> +  # There is no install target in the Makefile
> +  installPhase = ''
> +    install -D braincurses $out/bin/braincurses

Could be even shorter :-)

```
install -Dt $out/bin braincurses
```
