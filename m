From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymssql: init at 2.1.4
Date: Mon, 19 Nov 2018 17:59:08 +0000
Message-ID: <50699.rc234721968@nixpkgs.nixlore.dev>
In-Reply-To: <50699.rc234666357@nixpkgs.nixlore.dev>
References: <50699@nixpkgs.nixlore.dev> <50699.rc234666357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50699#discussion_r234721968
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1yvs3azd8dkf40lybr9wvswvf4hbxn5ys9ypansmbbb328dyn09j";
> +  };
> +
> +  buildInputs = [cython setuptools-git];
> +  propagatedBuildInputs = [freetds];
> +  doCheck = false;

The tests require an SQL Server instance, so I just skipped them.
If that's OK, I'll add the comment right away
