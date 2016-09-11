From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Sun, 11 Sep 2016 08:48:33 +0000
Message-ID: <18194.c246169322@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-246169322
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking into this. Currently I found that the swig-python extension is not building because the builder uses `clang` compiling a C++ file, when it should actually use `clang++`, so obviously it can't find `<stdexcept>`.
_Edit:_
<strike>Looks like [unsetting `CXX`](https://github.com/NixOS/nixpkgs/blob/f97ba3070a1881619cb5e066f7084ed86e193c25/pkgs/development/libraries/gdal/default.nix#L24) is the culprit.</strike>
_Edit 2:_
Oddly enough removing the `unset CXX` is still not enough for the builder to pick `clang++`.
