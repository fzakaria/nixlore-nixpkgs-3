From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-ldap-test: init at 0.3.1
Date: Tue, 16 Oct 2018 23:29:53 +0000
Message-ID: <48590.rc225740435@nixpkgs.nixlore.dev>
In-Reply-To: <48590.patch.5ac9af234060@nixpkgs.nixlore.dev>
References: <48590@nixpkgs.nixlore.dev> <48590.patch.5ac9af234060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48590#discussion_r225740435
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ldap-test/default.nix b/pkgs/development/python-modules/python-ldap-test/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1qh9x3lncaldnw79fgpqbayichs8pbz8abr6pxb5qxbs7zrnyrwf";
> +  };
> +
> +  propagatedBuildInputs = [ py4j ];
> +
> +  # Tests needs java to be present in path
> +  doCheck = false;

would it be sufficient to add Java as checkInput and alter `$PATH` in the `checkPhase`?

I'm not entirely sure yet if we actually want to add `java` to the closure.
