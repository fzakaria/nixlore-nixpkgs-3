From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.notedown: init at 1.5.1
Date: Thu, 07 Feb 2019 19:48:03 +0000
Message-ID: <55284.rc254842147@nixpkgs.nixlore.dev>
In-Reply-To: <55284.patch.d33c0dacf7e9@nixpkgs.nixlore.dev>
References: <55284@nixpkgs.nixlore.dev> <55284.patch.d33c0dacf7e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55284#discussion_r254842147
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc-attributes/default.nix b/pkgs/development/python-modules/pandoc-attributes/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "69221502dac74f5df1317011ce62c85a83eef5da3b71c63b1908e98224304a8c";
> +  };
> +
> +  buildInputs = [
> +    pandocfilters

why isn't this part of `propagatedBuildInputs`? It's also needed at runtime.
