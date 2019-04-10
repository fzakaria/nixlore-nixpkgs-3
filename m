From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python package build input executables not in PATH in development mode shell
Date: Wed, 10 Apr 2019 12:37:55 +0000
Message-ID: <59257.c481673007@nixpkgs.nixlore.dev>
In-Reply-To: <59257@nixpkgs.nixlore.dev>
References: <59257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59257#issuecomment-481673007
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python packages now have `strictDeps = true;` so only `nativeBuildInputs` are in PATH iirc.
This shell.nix seems to work:
```nix
let
  pkgs = import <nixpkgs> {};
in pkgs.python3Packages.buildPythonPackage rec {
  pname = "test";
  version = "0.0.0";
  src = ./.;
  nativeBuildInputs = with pkgs; [ python3Packages.jupyterhub wget ];
  propagatedBuildInputs = with pkgs.python3Packages; [ jupyterhub ];
  doCheck = false;
}
```
