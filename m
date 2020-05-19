From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.callCabal2nix has no way to specify cabal2nix flags
Date: Tue, 19 May 2020 17:11:59 +0000
Message-ID: <46477.c630957621@nixpkgs.nixlore.dev>
In-Reply-To: <46477@nixpkgs.nixlore.dev>
References: <46477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46477#issuecomment-630957621
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just find out the way to do this:

```
pkgs.haskell.lib.enableCabalFlag (pkgs.haskellPackages.callCabal2nix name src {}) "myflag";
```
