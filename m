From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.wrapPython: fix makeWrapperArgs
Date: Sat, 28 Dec 2019 20:33:12 +0000
Message-ID: <76283.c569449059@nixpkgs.nixlore.dev>
In-Reply-To: <76283@nixpkgs.nixlore.dev>
References: <76283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76283#issuecomment-569449059
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke pythonPackages.setuptools:
```
# nix-build -Q https://github.com/NixOS/nixpkgs/archive/4a2621da53705b602bcdd8460157517f23d14cff.tar.gz -A python3.pkgs.setuptools
these derivations will be built:
  /nix/store/dzl8i9gwvjw91n5wgbvfgyshqf2rq45s-python3.7-setuptools-42.0.2.drv
building '/nix/store/dzl8i9gwvjw91n5wgbvfgyshqf2rq45s-python3.7-setuptools-42.0.2.drv'...
builder for '/nix/store/dzl8i9gwvjw91n5wgbvfgyshqf2rq45s-python3.7-setuptools-42.0.2.drv' failed with exit code 1; last 10 log lines:
  145 wrapProgram /nix/store/xi3kdsxzn7nz6wdhghfzpfl9w90k5mbb-hook/nix-support/setup-hook
  118 wrapPythonProgramsIn /nix/store/b2i442f7v0mr17cz2a0nqywymr9axpxc-hook/nix-support/setup-hook
  4 wrapPythonPrograms /nix/store/b2i442f7v0mr17cz2a0nqywymr9axpxc-hook/nix-support/setup-hook
  81 _callImplicitHook /nix/store/cis5rcj9qvm94wq7ch500jnszshc3wx8-stdenv-linux/setup
  98 _eval /nix/store/cis5rcj9qvm94wq7ch500jnszshc3wx8-stdenv-linux/setup
  41 runHook /nix/store/cis5rcj9qvm94wq7ch500jnszshc3wx8-stdenv-linux/setup
  1189 fixupPhase /nix/store/cis5rcj9qvm94wq7ch500jnszshc3wx8-stdenv-linux/setup
  1299 genericBuild /nix/store/cis5rcj9qvm94wq7ch500jnszshc3wx8-stdenv-linux/setup
  2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
error: build of '/nix/store/dzl8i9gwvjw91n5wgbvfgyshqf2rq45s-python3.7-setuptools-42.0.2.drv' failed
# nix-build -Q https://github.com/NixOS/nixpkgs/archive/42b5c7e994c827b90e1a5432314e9c7513c99926.tar.gz -A python3.pkgs.setuptools
/nix/store/77qmmhipzpjpz2c6zd927rqqrkyzylmk-python3.7-setuptools-42.0.2
```
