From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.elm-test: No such file or directory
Date: Sun, 28 Oct 2018 10:49:44 +0000
Message-ID: <45280.c433694223@nixpkgs.nixlore.dev>
In-Reply-To: <45280@nixpkgs.nixlore.dev>
References: <45280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45280#issuecomment-433694223
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mdevlamynck/nixpkgs/tree/elm-test
This branch contains a package for elmi-to-json and a package for elm-test (for elm 0.19.0). These were generated with cabal2nix and node2nix. 

Remaining problems:
* ~~elmi-to-json~~:
  * ~~the dependency rainbow-0.30.0.2 fails to build~~
* elm-test:
  * the dependency fsevents 1.1.2 fails to build (install script trying to request the url http://www.example.com/glob)
  * the path to the binary elmi-to-json needs to be patched in `lib/runner.js`.
