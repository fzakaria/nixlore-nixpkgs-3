From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to package gaminganywhere
Date: Sun, 24 Feb 2019 12:01:40 +0000
Message-ID: <56273.c466767615@nixpkgs.nixlore.dev>
In-Reply-To: <56273@nixpkgs.nixlore.dev>
References: <56273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56273#issuecomment-466767615
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the things `callPackage` does is that it calls the function in the file with attributes from `nixpkgs` as the arguments. If you want to use `gnutar` in the expression, you need to accept is as argument (the first line). Then you can go forward with the actual usage like one of these:

- `inherit` it in `mkDerivation` so that the builder sees it as an environment variable
- add it to `buildInputs` so that `mkDerivation` passes it in `PATH` variable to builder

I recommend reading [`nix-pills`](https://nixos.org/nixos/nix-pills/) if you want to learn how `mkDerivation` works.
