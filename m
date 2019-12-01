From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.mahotas: 1.4.7 -> 1.4.9
Date: Sun, 01 Dec 2019 21:13:38 +0000
Message-ID: <74579.c560159839@nixpkgs.nixlore.dev>
In-Reply-To: <74579@nixpkgs.nixlore.dev>
References: <74579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74579#issuecomment-560159839
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that was probably an issue with nix-shell and python shell hooks

although, arch looks broken, do you mind just limiting it to the x86_64 platforms?

```
mahotas.tests.test_texture.test_negative_values_haralick ... double free or corruption (out)
/nix/store/ajl8y9l58rh0jl9aavd6zwbjzkc6a2k7-stdenv-linux/setup: line 1299:   489 Aborted                 (core dumped) python setup.py test
builder for '/nix/store/y4in33c7gykjdfwkxjpp6pkfihka7fyj-python3.8-mahotas-1.4.9.drv' failed with exit code 134
error: build of '/nix/store/y4in33c7gykjdfwkxjpp6pkfihka7fyj-python3.8-mahotas-1.4.9.drv' failed
```
