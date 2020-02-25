From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.livelossplot: init at v0.5.0
Date: Tue, 25 Feb 2020 20:42:01 +0000
Message-ID: <77281.rc384114406@nixpkgs.nixlore.dev>
In-Reply-To: <77281.patch.43d6898ea2dd@nixpkgs.nixlore.dev>
References: <77281@nixpkgs.nixlore.dev> <77281.patch.43d6898ea2dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77281#discussion_r384114406
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/livelossplot/default.nix b/pkgs/development/python-modules/livelossplot/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo   = pname;
> +    rev    = "v.${version}";
> +    sha256 = "0hih8z6y8pb1khp9nf8r4v4a4lv0rzrisd350qiakim83kakfy10";
> +  };
> +
> +  propagatedBuildInputs = [ matplotlib notebook ];
> +
> +  doCheck = false;

just to give some assurance that the package is actually usable.
```suggestion
  doCheck = false;
  pythonImportsCheck = [ "livelossplot" ];
```
