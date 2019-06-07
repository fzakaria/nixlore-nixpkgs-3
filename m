From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python package build input executables not in PATH in development mode shell
Date: Fri, 07 Jun 2019 15:39:38 +0000
Message-ID: <59257.c499934663@nixpkgs.nixlore.dev>
In-Reply-To: <59257@nixpkgs.nixlore.dev>
References: <59257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59257#issuecomment-499934663
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to add jupyterlab or jupyterhub to nativeBuildInputs:

```
  nativeBuildInputs = with pkgs.python3Packages; [ jupyterlab ];
```

But I get the following warnings and the nix shell is totally broken:

```
$ nix-shell
bash: /nix/store/fvv5pvb1j7hvq7p6xk6frh4xi5hfll5s-coreutils-8.30/bin/mktemp: Argument list too long
bash: /nix/store/fvv5pvb1j7hvq7p6xk6frh4xi5hfll5s-coreutils-8.30/bin/mkdir: Argument list too long
bash: /nix/store/nqvqkrkfbl824bsv5zfyjj55h1rvyvbq-python3.7-bootstrapped-pip-18.1/bin/pip: Argument list too long
```

Weird thing is that I have two machines with the same nixpkgs version but the other one gives these errors and the other one works just fine.. Any ideas what's wrong or is there some other way to add jupyterlab etc to PATH in nix shell?
