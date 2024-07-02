From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use pkg-config with split-outputs for static libs?
Date: Tue, 02 Jul 2024 20:09:14 +0000
Message-ID: <66461.c2204297959@nixpkgs.nixlore.dev>
In-Reply-To: <66461@nixpkgs.nixlore.dev>
References: <66461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66461#issuecomment-2204297959
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is old, but still actual (and very annoying to debug). So... this may be useful to get a quick way to reproduce & workaround for zlib:

```
 ~  λ  nix-shell -p 'zlib.static'
running inside nix-shell, not starting fish shell

[nix-shell:~]$ NIX_DEBUG=1 gcc /dev/null 2>&1 | grep zlib
  -L/nix/store/ys2ll3pdiv6a4ynb0qwskncmrh5a2ypf-zlib-1.3.1-static/lib
  -L/nix/store/ys2ll3pdiv6a4ynb0qwskncmrh5a2ypf-zlib-1.3.1-static/lib
  -L/nix/store/ys2ll3pdiv6a4ynb0qwskncmrh5a2ypf-zlib-1.3.1-static/lib
  -L/nix/store/ys2ll3pdiv6a4ynb0qwskncmrh5a2ypf-zlib-1.3.1-static/lib

 ~  λ  nix-shell -p '(zlib.override { shared = false; static = true; })'
running inside nix-shell, not starting fish shell

[nix-shell:~]$ NIX_DEBUG=1 gcc /dev/null 2>&1 | grep zlib
  /nix/store/y4sbra9h2cca2p3ih8jfhz6cq6zqa823-zlib-1.3.1-dev/include
  /nix/store/y4sbra9h2cca2p3ih8jfhz6cq6zqa823-zlib-1.3.1-dev/include
  -L/nix/store/bifknm3wypci4k9ns77ksjpki067sbj8-zlib-1.3.1/lib
  -L/nix/store/bifknm3wypci4k9ns77ksjpki067sbj8-zlib-1.3.1/lib
  -L/nix/store/bifknm3wypci4k9ns77ksjpki067sbj8-zlib-1.3.1/lib
  -L/nix/store/bifknm3wypci4k9ns77ksjpki067sbj8-zlib-1.3.1/lib
```
