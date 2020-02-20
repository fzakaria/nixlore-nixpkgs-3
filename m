From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Codebraid: init at 0.5.0-unstable-2019-12-11
Date: Thu, 20 Feb 2020 04:40:30 +0000
Message-ID: <80536.rc381745335@nixpkgs.nixlore.dev>
In-Reply-To: <80536.patch.5acbf3133c80@nixpkgs.nixlore.dev>
References: <80536@nixpkgs.nixlore.dev> <80536.patch.5acbf3133c80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80536#discussion_r381745335
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bespon/default.nix b/pkgs/development/python-modules/bespon/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0698vx1kh8c84f5qfhl4grdlyn1lljvdih8yczdz0pql8wkn8i7v";
> +  };
> +
> +  propagatedBuildInputs = [ ];
> +

```suggestion
  # upstream doesn't contain tests
  doCheck = false;
  
  pythonImportsCheck = [ "bespon" ];
```
