From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell developPackage error: creating directory '/nix/var
Date: Sat, 09 Apr 2022 01:29:17 +0000
Message-ID: <45775.c1093562030@nixpkgs.nixlore.dev>
In-Reply-To: <45775@nixpkgs.nixlore.dev>
References: <45775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45775#issuecomment-1093562030
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this issue was opened, it appears that `developPackage` and `cabal2nix` have been fixed:

- `developPackage` now uses `""` as the name of the resulting derivation when passes a path (like `./.`).
- `cabal2nix` / `callCabal2nix` tries to find the `.cabal` file for the passed-in package even if it doesn't match the name it was given.
