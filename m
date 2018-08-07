From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mycli: 1.6.0 -> 1.17.0
Date: Tue, 07 Aug 2018 07:10:19 +0000
Message-ID: <44571.rc208120509@nixpkgs.nixlore.dev>
In-Reply-To: <44571.patch.16cfc2a602ca@nixpkgs.nixlore.dev>
References: <44571@nixpkgs.nixlore.dev> <44571.patch.16cfc2a602ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44571#discussion_r208120509
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymysql/default.nix b/pkgs/development/python-modules/pymysql/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0gvi63f1zq1bbd30x28kqyx351hal1yc323ckp0mihainb5n1iwy";
> +  };
> +
> +  propagatedBuildInputs = [ cryptography ];
> +
> +  buildInputs = [ unittest2 ];

I think this is not necessary.
