From: "Azulinho" <Azulinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to customize modules available to virtualenv
Date: Thu, 12 Jan 2017 15:32:10 +0000
Message-ID: <66.c272193753@nixpkgs.nixlore.dev>
In-Reply-To: <66@nixpkgs.nixlore.dev>
References: <66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66#issuecomment-272193753
X-GitHub-Login: Azulinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgeerds I also got a lot of trouble when I had to work on a python project and attempted to get a virtualenv working inside a nix-shell, this particular default.nix worked for me:
```
with import <nixpkgs> {};
with pkgs.python27Packages;

buildPythonPackage { 
  name = "impurePythonEnv";
  buildInputs = [
    taglib
    openssl
    git
    libxml2
    libxslt
    libzip
    python27Full
    python27Packages.virtualenv
    python27Packages.pip
    stdenv
    zlib ];
  src = null;
  # When used as `nix-shell --pure`
  shellHook = ''
  unset http_proxy
  export GIT_SSL_CAINFO=/etc/ssl/certs/ca-bundle.crt
  virtualenv --no-wheel --no-setuptools venv 
  export PATH=$PWD/venv/bin:$PATH
  pip install -r requirements.txt --no-use-wheel
  '';
}

```
