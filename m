From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Mon, 26 Nov 2018 10:46:19 +0000
Message-ID: <50951.rc236202708@nixpkgs.nixlore.dev>
In-Reply-To: <50951.patch.962bc254a0df@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.patch.962bc254a0df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236202708
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/affine/default.nix b/pkgs/development/python-modules/affine/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "2.2.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0j3mvcnmgjvvm0znqyf7xylq7i89zjf4dq0g8280xs6bwbl5cvih";
> +  };
> +
> +  checkInputs = [ pytest ];

You might want to add
```
checkPhase = ''
  py.test
'';
```
because that runs 62 instead of only 46 tests and it's what upstream uses.
