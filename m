From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-ldap-test: init at 0.3.1
Date: Tue, 16 Oct 2018 23:35:08 +0000
Message-ID: <48590.rc225741262@nixpkgs.nixlore.dev>
In-Reply-To: <48590.rc225740435@nixpkgs.nixlore.dev>
References: <48590@nixpkgs.nixlore.dev> <48590.rc225740435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48590#discussion_r225741262
X-GitHub-Login: PsyanticY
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

@Ma27  I think that might work. Nonetheless, I checked the other python packages and I couldn't find any one using JAVA so i dropped the idea.
