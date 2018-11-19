From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymssql: init at 2.1.4
Date: Mon, 19 Nov 2018 15:36:47 +0000
Message-ID: <50699.rc234666357@nixpkgs.nixlore.dev>
In-Reply-To: <50699.patch.83fd13eaff27@nixpkgs.nixlore.dev>
References: <50699@nixpkgs.nixlore.dev> <50699.patch.83fd13eaff27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50699#discussion_r234666357
X-GitHub-Login: FRidh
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

Why are the tests disabled? Include a comment in the expression explaining why the tests are disabled.
