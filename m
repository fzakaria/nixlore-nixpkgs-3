From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Tue, 20 Mar 2018 21:37:09 +0000
Message-ID: <34980.rc175930936@nixpkgs.nixlore.dev>
In-Reply-To: <34980.rc175471179@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.rc175471179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r175930936
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authres/default.nix b/pkgs/development/python-modules/authres/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "1.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1mcllhrwr23hwa2jn3m15k29ks1205ymwafjzchh8ma664hnzv6v";
> +  };
> +
> +  checkInputs = [ pytest ];

@leenaars It should be
```
checkInputs = [ ];
checkPhase = ''
  # run doctests
  python -m authres
'';
