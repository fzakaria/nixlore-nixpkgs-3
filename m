From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magnetico: init package and service
Date: Tue, 27 Aug 2019 19:41:04 +0000
Message-ID: <64738.rc318262216@nixpkgs.nixlore.dev>
In-Reply-To: <64738.patch.fc4ca1aead49@nixpkgs.nixlore.dev>
References: <64738@nixpkgs.nixlore.dev> <64738.patch.fc4ca1aead49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64738#discussion_r318262216
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/magnetico/default.nix b/pkgs/applications/networking/p2p/magnetico/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [ go-bindata ];
> +  buildPhase = ''
> +    make magneticow magneticod
> +  '';
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    make test

This should be the default, so no need to set `checkPhase` at all
