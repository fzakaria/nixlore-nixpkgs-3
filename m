From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vint: init at 0.3.11
Date: Mon, 13 Feb 2017 20:21:06 +0000
Message-ID: <22497.rc100888463@nixpkgs.nixlore.dev>
In-Reply-To: <22497.patch.88b8f38e71d9@nixpkgs.nixlore.dev>
References: <22497@nixpkgs.nixlore.dev> <22497.patch.88b8f38e71d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22497#discussion_r100888463
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vim-vint/default.nix b/pkgs/development/tools/vim-vint/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.3.11";
> +
> +  src = pkgs.fetchurl{
> +    url = "mirror://pypi/v/vim-vint/${name}.tar.gz";
> +    sha256 = "cda7090116b3aea12bdfe8ed44e71ead739df4e7e0ad24e27bb87754dedb613b";
> +  };
> +
> +  # OSX keeps getting error: `Download error on https://pypi.python.org/simple/coverage: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed (_ssl.c:720) -- Some packages may not be found!`

`pip` automatically attempts to download dependencies but we've blocked that. You should provide the dependencies via nix.
