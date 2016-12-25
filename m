From: "psychomario" <psychomario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.voltron: init at 0.1.7
Date: Sun, 25 Dec 2016 11:54:09 +0000
Message-ID: <21398.rc93827890@nixpkgs.nixlore.dev>
In-Reply-To: <21398.rc93824919@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev> <21398.rc93824919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398#discussion_r93827890
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -31763,6 +31763,128 @@ EOF
> [...]
> +
> +  scruffington = buildPythonPackage rec {
> +    pname = "scruffington";
> +    name = "${pname}-${version}";
> +    version = "0.3.7";
> +    format = "wheel";
> +    src = pkgs.fetchurl {
> +      url = "https://pypi.python.org/packages/6c/73/18d180df19d55e8803731ad638513038906914063bd9bde8eea3cfa1ece5/${name}-py2.py3-none-any.whl";

The two libraries I've not done this for only offer `.whl` files on pypi, and I couldn't find any examples of the hashless url, do you know the correct format for this?
