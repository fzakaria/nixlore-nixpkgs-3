From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.glom: init at 18.3.1
Date: Thu, 29 Nov 2018 17:46:04 +0000
Message-ID: <51179.rc237591017@nixpkgs.nixlore.dev>
In-Reply-To: <51179.patch.7dc9db5f3d37@nixpkgs.nixlore.dev>
References: <51179@nixpkgs.nixlore.dev> <51179.patch.7dc9db5f3d37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51179#discussion_r237591017
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glom/default.nix b/pkgs/development/python-modules/glom/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    inherit pname version;
> +    sha256 = "10rabxqg6v03mcsavdpd5j3slvxmmxj64fn4409zmn12sb0l4a6v";
> +  };
> +
> +  propagatedBuildInputs = [ boltons attrs face ];
> +
> +  checkInputs = [ pytest ];
> +  checkPhase = "py.test glom/test";

Why not use `pytest`?
