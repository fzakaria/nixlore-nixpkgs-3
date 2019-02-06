From: "rbrewer123" <rbrewer123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyznap: init at 1.1.2
Date: Wed, 06 Feb 2019 15:27:47 +0000
Message-ID: <53563.rc254317377@nixpkgs.nixlore.dev>
In-Reply-To: <53563.rc252606573@nixpkgs.nixlore.dev>
References: <53563@nixpkgs.nixlore.dev> <53563.rc252606573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53563#discussion_r254317377
X-GitHub-Login: rbrewer123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/pyznap/default.nix b/pkgs/tools/backup/pyznap/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "9ac0da5d7f6461d1d6f128362786e297144b415f9e3a2f1835642ab3dda82d55";
> +  };
> +
> +  propagatedBuildInputs = [ configparser paramiko ];
> +
> +  doCheck = false;

Further digging reveals that the PyPI release of the package doesn't include the tests.
