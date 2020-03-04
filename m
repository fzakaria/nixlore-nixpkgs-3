From: "haskelious" <haskelious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminer: init at 4.7.6
Date: Wed, 04 Mar 2020 20:41:12 +0000
Message-ID: <81717.rc387921733@nixpkgs.nixlore.dev>
In-Reply-To: <81717.rc387724369@nixpkgs.nixlore.dev>
References: <81717@nixpkgs.nixlore.dev> <81717.rc387724369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81717#discussion_r387921733
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/adminer/default.nix b/pkgs/servers/adminer/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  # not using fetchFromGitHub as the git repo relies on submodules that are included in the tar file
> +  src = fetchurl {
> +    url = "https://github.com/vrana/adminer/releases/download/v${version}/adminer-${version}.tar.gz";
> +    sha256 = "1zgvscz7jk32qga8hp2dg89h7y72v05vz4yh4lq2ahhwwkbnsxpi";
> +  };
> +
> +  buildInputs = with phpPackages; [ php composer ];

I do not think this should go to `phpPackages` as it makes use of PHP but is not an extension of PHP in the same way as the other packages in `phpPackages` are. Those are mainly PECL packages, and I could not find in that list a web app like `adminer` is.
