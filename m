From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: use multiple outputs for GNUInstallDirs
Date: Fri, 28 Dec 2018 01:30:59 +0000
Message-ID: <52859.c450268512@nixpkgs.nixlore.dev>
In-Reply-To: <52859@nixpkgs.nixlore.dev>
References: <52859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52859#issuecomment-450268512
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we should make these conditional on `$outputs != "out"`?

That's an interesting idea! For the purpose of preventing breakage of packages that expect these variables to contain relative paths, it might be even better to individually compare them to `$out` to avoid setting them even in some multiple output derivations:
```
if [ "${!outputBin}" != "$out" ]; then
    …-DCMAKE_INSTALL_BINDIR=…
    …-DCMAKE_INSTALL_SBINDIR=…
fi
if [ "${!outputInclude} != $out" ]; …
```
For the purpose of preventing useless CMake warnings, it is better to save them to a CMake cache file rather than to pass them on the command line.
