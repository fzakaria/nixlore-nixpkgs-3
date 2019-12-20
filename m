From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: 3.15.4 -> 3.16.2
Date: Fri, 20 Dec 2019 14:41:08 +0000
Message-ID: <74293.c567947397@nixpkgs.nixlore.dev>
In-Reply-To: <74293@nixpkgs.nixlore.dev>
References: <74293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74293#issuecomment-567947397
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the changelog:

> The “CMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY” variable has been
> deprecated. Use the “CMAKE_FIND_USE_PACKAGE_REGISTRY” variable
> instead.

```ShellSession
$ rg CMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY
pkgs/development/libraries/quickder/default.nix
43:    "-DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON"

pkgs/development/tools/build-managers/cmake/setup-hook.sh
99:    cmakeFlags="-DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON $cmakeFlags"
```

Otherwise the changelog looks fine.
