From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hangups: 0.4.4
Date: Sat, 07 Apr 2018 21:54:41 +0000
Message-ID: <38255.rc179928839@nixpkgs.nixlore.dev>
In-Reply-To: <38255.patch.53811622a7a5@nixpkgs.nixlore.dev>
References: <38255@nixpkgs.nixlore.dev> <38255.patch.53811622a7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38255#discussion_r179928839
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/hangups/default.nix b/pkgs/applications/networking/instant-messengers/hangups/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  checkInputs = [ 
> +    pythonPackages.docutils
> +    pythonPackages.pytest
> +  ];
> +  
> +  checkPhase = ''
> +    python3 setup.py check --metadata --restructuredtext --strict

That doesn't really test anything. Something like
```
checkPhase = ''
  py.test
'';
```
should work. However, you'll need to use `fetchFromGitHub` as the tests are not included in the PyPI tarball.
