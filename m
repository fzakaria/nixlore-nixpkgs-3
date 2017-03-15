From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cligh : init at 0.3, pyGithub : init at 1.32, python-jose : init at 1.3.2
Date: Wed, 15 Mar 2017 13:52:18 +0000
Message-ID: <23914.rc106169227@nixpkgs.nixlore.dev>
In-Reply-To: <23914.rc106139247@nixpkgs.nixlore.dev>
References: <23914@nixpkgs.nixlore.dev> <23914.rc106139247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23914#discussion_r106169227
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -20338,6 +20357,25 @@ in {
> [...]
> +    name = "pyGithub-${version}";
> +    version = "1.32";
> +    src = pkgs.fetchurl {
> +      url = "https://github.com/PyGithub/PyGithub/archive/v${version}.tar.gz";
> +      sha256 = "0gip9ksm0m78wd2rhv4ahdaclw5fqz1f7bpdv8y3zpq7i9crf443";
> +    };
> +    propagatedBuildInputs = with self; [ python-jose ];
> +    buildInput = with pkgs; [ openssl pkgconfig ];

You're right. Anyway, both openssl and pkgconfig are found to be unnecessary so I removed the line. I do not remember why I put them in.
