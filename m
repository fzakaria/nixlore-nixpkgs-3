From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't find crystal dependency.
Date: Wed, 22 Nov 2017 08:04:07 +0000
Message-ID: <31844.c346272477@nixpkgs.nixlore.dev>
In-Reply-To: <31844@nixpkgs.nixlore.dev>
References: <31844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31844#issuecomment-346272477
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `crystal` will also try to search dependencies installed in `./lib`.
However, when using `nix-build`, we need to put their dependencies into nix store, so `buildCommand` should become something like:
```Nix
buildCommand = ''
  cp -r ${./lib} lib
  crystal build $src -o $out
'';
```
Unfortunately, currently we do not have a pretty solution to build crystal packages.
