From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Sat, 13 Jul 2019 16:15:05 +0000
Message-ID: <64705.rc303210556@nixpkgs.nixlore.dev>
In-Reply-To: <64705.rc303210243@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev> <64705.rc303210243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#discussion_r303210556
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdf/default.nix b/pkgs/development/python-modules/vdf/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ValvePython";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "19xqjq2159w2l9vaxlkickvy3zksp9ssdkvbfcfggxz31miwp1zr";
> +  };
> +
> +  checkInputs = [ mock ];

see

>You can do so by overriding the checkPhase to run
> https://github.com/ValvePython/vdf/blob/master/Makefile#L8

Python packages don't run `make`.
