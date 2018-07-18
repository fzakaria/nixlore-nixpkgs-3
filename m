From: "Azulinho" <Azulinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manual: "python modules using pip in a virtualenv" example don't work
Date: Wed, 18 Jul 2018 16:11:01 +0000
Message-ID: <43737.c405987533@nixpkgs.nixlore.dev>
In-Reply-To: <43737@nixpkgs.nixlore.dev>
References: <43737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43737#issuecomment-405987533
X-GitHub-Login: Azulinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeap, I had that problem a few weeks ago, think it was related to some pip update
this is what I have on my default.nixs for python
```
┌─[azul][w520][~/nix-shell-profiles]
└─▪ cat python.nix 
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
    libffi
    zlib ];
  src = null;
  # When used as `nix-shell --pure`
  shellHook = ''
  unset http_proxy
  export GIT_SSL_CAINFO=/etc/ssl/certs/ca-bundle.crt
  virtualenv --no-wheel --no-setuptools venv 
  wget -c https://bootstrap.pypa.io/get-pip.py
  venv/bin/python get-pip.py
  venv/bin/pip install -r requirements.txt --no-use-wheel
  venv/bin/pip install jedi
  venv/bin/pip install ipython==5.2.0
  venv/bin/pip install pylint
  venv/bin/pip install flake8
  export PATH=$PWD/venv/bin:$PATH
  '';
}
```
