From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odbc: begin generalizing over different driver managers
Date: Thu, 08 Dec 2016 17:13:33 +0000
Message-ID: <20960.rc91560444@nixpkgs.nixlore.dev>
In-Reply-To: <20960.patch.a9f03c7a0db4@nixpkgs.nixlore.dev>
References: <20960@nixpkgs.nixlore.dev> <20960.patch.a9f03c7a0db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20960#discussion_r91560444
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/odbc/odbc-drivers.nix b/pkgs/development/libraries/odbc/odbc-drivers.nix
> @@ -0,0 +1,8 @@
> +{ callPackage, libiodbc, unixODBC, unixODBC-MSSQL }:
> +
> +# TODO make other drivers from unixODBCDrivers agnostic about
> +# the driver manager and import them here
> +{
> +  mssql = callPackage ./msodbcsql { odbcDriverManager = "unixODBC-MSSQL";
> +                                    odbcDriverManagerDrv = unixODBC-MSSQL; };

I’m not sure about that interface. It was the best solution I could come up with; The strings are used as a kind of open enumeration and the drivers should check for the driver managers they are incompatible with.
