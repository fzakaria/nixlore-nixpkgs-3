From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Sat, 09 Nov 2019 00:07:41 +0000
Message-ID: <73074.rc344411883@nixpkgs.nixlore.dev>
In-Reply-To: <73074.patch.d758b24e802d@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.patch.d758b24e802d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r344411883
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-bcrypt/default.nix b/pkgs/development/python-modules/flask-bcrypt/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    flask
> +    bcrypt
> +  ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} test_bcrypt.py

we might be able to just say `python test_bcrypt.py` here.
