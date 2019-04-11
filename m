From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrouting: init at 2.6.2
Date: Thu, 11 Apr 2019 04:38:04 +0000
Message-ID: <59292.rc274255101@nixpkgs.nixlore.dev>
In-Reply-To: <59292.patch.1f69a954e620@nixpkgs.nixlore.dev>
References: <59292@nixpkgs.nixlore.dev> <59292.patch.1f69a954e620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59292#discussion_r274255101
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgrouting.nix b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  configurePhase = ''
> +    mkdir -p build
> +    cd build
> +    cmake -L ../
> +  '';
> +
> +  installPhase = ''

This phase might not be needed as well. ```make install``` should include everything.
