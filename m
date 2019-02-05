From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyznap: init at 1.1.2
Date: Tue, 05 Feb 2019 08:33:31 +0000
Message-ID: <53563.rc253770198@nixpkgs.nixlore.dev>
In-Reply-To: <53563.rc252606573@nixpkgs.nixlore.dev>
References: <53563@nixpkgs.nixlore.dev> <53563.rc252606573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53563#discussion_r253770198
X-GitHub-Login: FlorianFranzen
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

In that case just add the extra packages needed for testing to ```checkInputs```.
