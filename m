From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colormath: init at 3.0.0
Date: Mon, 06 Jan 2020 20:39:03 +0000
Message-ID: <76962.rc363472470@nixpkgs.nixlore.dev>
In-Reply-To: <76962.patch.4793e84b09a6@nixpkgs.nixlore.dev>
References: <76962@nixpkgs.nixlore.dev> <76962.patch.4793e84b09a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76962#discussion_r363472470
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colormath/default.nix b/pkgs/development/python-modules/colormath/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3d4605af344527da0e4f9f504fad7ddbebda35322c566a6c72e28edb1ff31217";
> +  };
> +
> +  # Are there no tests?
> +  doCheck = false;

please checkout from github to get tests, looks like they use nose

```
  checkInputs = [ nose ];
  checkPhase = ''
    nosetests
  '';
```
