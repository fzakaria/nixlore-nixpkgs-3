From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trytond: init at 4.2.1
Date: Mon, 20 Feb 2017 20:08:18 +0000
Message-ID: <22944.rc102085737@nixpkgs.nixlore.dev>
In-Reply-To: <22944.rc102078627@nixpkgs.nixlore.dev>
References: <22944@nixpkgs.nixlore.dev> <22944.rc102078627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22944#discussion_r102085737
X-GitHub-Login: FRidh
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

That's correct, meta.platform is inherited from the interpreter. Unless you want to further restrict the platforms there's no need setting it.
