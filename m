From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trytond: init at 4.2.1
Date: Mon, 20 Feb 2017 19:12:42 +0000
Message-ID: <22944.rc102078627@nixpkgs.nixlore.dev>
In-Reply-To: <22944.patch.a2dd4ea7d157@nixpkgs.nixlore.dev>
References: <22944@nixpkgs.nixlore.dev> <22944.patch.a2dd4ea7d157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22944#discussion_r102078627
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-sql/default.nix b/pkgs/development/python-modules/python-sql/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +    sha256 = "0xik939sxqfqqbpgcsnfjnws692bjip32khgwhq1ycphfy7df3h2";
> +  };
> +  meta = {
> +    homepage = "http://python-sql.tryton.org/";
> +    description = "A library to write SQL queries in a pythonic way";
> +    maintainers = with lib.maintainers; [ johbo ];
> +    license = lib.licenses.bsd3;
> +    platform = lib.platforms.all;

I wonder if it would be better to remove `platform` from the meta section. After skimming over the nixpkgs manual again it seems that it might be better to not set it here so that it will be inherited from the python interpreter.
