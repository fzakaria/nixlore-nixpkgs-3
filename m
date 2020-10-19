From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Mon, 19 Oct 2020 14:58:49 +0000
Message-ID: <85810.rc507822970@nixpkgs.nixlore.dev>
In-Reply-To: <85810.r511858554@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.r511858554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r507822970
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0db5f10z18vd067msi7ajs6wknj6fx8iw7wmqpsbmw5y4vvi04ba";
> +  };
> +
> +  propagatedBuildInputs = [ pysha3 ];
> +
> +  doCheck = false;

Please add a comment about why tests are disabled.
