From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Mon, 18 Apr 2016 22:18:36 +0000
Message-ID: <10874.c211604176@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-211604176
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Few notes:
- Impure defaults https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/default.nix#L9 and https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/default.nix#L42-L89 can be moved to some other file, they are passed to whatever the entry point in `stdenv/*` turns out to be.
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/stdenv.nix probably belongs elsewhere I think.
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/default.nix#L138-L146 stdenv stages would call this function and perhaps provide the chain of things to be fixed.
