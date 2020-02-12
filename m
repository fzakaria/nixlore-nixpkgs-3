From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ydiff: init at 1.1
Date: Wed, 12 Feb 2020 16:01:15 +0000
Message-ID: <79843.rc378346809@nixpkgs.nixlore.dev>
In-Reply-To: <79843.patch.02cdeb8bc708@nixpkgs.nixlore.dev>
References: <79843@nixpkgs.nixlore.dev> <79843.patch.02cdeb8bc708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79843#discussion_r378346809
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ydiff/default.nix b/pkgs/development/python-modules/ydiff/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "ydiff";
> +  version = "1.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0mxcl17sx1d4vaw22ammnnn3y19mm7r6ljbarcjzi519klz26bnf";
> +  };
> +

```suggestion

  # test suite requires a multitude of other version control tooling
  # currently only a single file, an import/usage should suffice
  checkPhase = ''
    $out/bin/ydiff --help
  '';
```
