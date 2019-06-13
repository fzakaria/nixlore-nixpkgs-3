From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages.pytest-watch: init at 4.2.0
Date: Thu, 13 Jun 2019 01:56:12 +0000
Message-ID: <63007.rc293180393@nixpkgs.nixlore.dev>
In-Reply-To: <63007.patch.04b7c8f571bd@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev> <63007.patch.04b7c8f571bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007#discussion_r293180393
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "df00594e55f8f8f826e0e345dc23863ebac066eb749f8229c515a0373669c5bb";
> +  };
> +
> +  doCheck = false; # tests written in Python 2; library compiles and runs properly otherwise.
> +  buildInputs = with pkgs; [ glibcLocales ];
> +  propagatedBuildInputs = with pythonPackages; [ pytest coverage ];
> +  preConfigure = ''
> +    export LC_ALL="en_US.UTF-8"

I think we can drop this. Locally it wasn't a problem to built if I removed it.
