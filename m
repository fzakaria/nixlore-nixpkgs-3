From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] infix: init at 1.2
Date: Sat, 15 Jun 2019 18:08:55 +0000
Message-ID: <63010.rc294055263@nixpkgs.nixlore.dev>
In-Reply-To: <63010.patch.7227c5174e23@nixpkgs.nixlore.dev>
References: <63010@nixpkgs.nixlore.dev> <63010.patch.7227c5174e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63010#discussion_r294055263
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    inherit pname version;
> +    sha256 = "df00594e55f8f8f826e0e345dc23863ebac066eb749f8229c515a0373669c5bb";
> +  };
> +
> +  doCheck = false; # tests written in Python 2; library compiles and runs properly otherwise.
> +  buildInputs = with pkgs; [ glibcLocales ];
> +  propagatedBuildInputs = with pythonPackages; [ pytest coverage ];
> +  preConfigure = ''

I don't think this is needed anymore
