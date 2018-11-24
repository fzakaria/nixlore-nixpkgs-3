From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 21:29:14 +0000
Message-ID: <50951.rc236054195@nixpkgs.nixlore.dev>
In-Reply-To: <50951.rc236054134@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.rc236054134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236054195
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snug/default.nix b/pkgs/development/python-modules/snug/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "15h74q6q4w960jfiyrj9zly65rizcqf15yknigj6dfyrla146zg4";
> +  };
> +
> +  buildInputs = [ glibcLocales ];
> +  LC_ALL = "en_US.UTF-8";
> +

We're also going to need to add these as inputs dependent on a whether it's that python interpreter version https://github.com/ariebovenberg/snug/blob/ce0e1ee4a984ee5beab3f7477baff1dff483c44d/setup.py#L42
