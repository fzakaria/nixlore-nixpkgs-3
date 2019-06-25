From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql: drop support for deprecated package & module option
Date: Tue, 25 Jun 2019 22:34:34 +0000
Message-ID: <63786.rc297420974@nixpkgs.nixlore.dev>
In-Reply-To: <63786.patch.7d44ceeb2c3a@nixpkgs.nixlore.dev>
References: <63786@nixpkgs.nixlore.dev> <63786.patch.7d44ceeb2c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63786#discussion_r297420974
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -67,7 +67,7 @@
>      };
>  
>      nativeBuildInputs = [ cmake ];
> -    buildInputs = [ unixODBC mysql55 ];
> +    buildInputs = [ unixODBC mysql ];

these derivations are marked as broken, and seem to fetch mysql 5.3 components even! Can we get these to work with a later mysql version, or maybe drop them too?
