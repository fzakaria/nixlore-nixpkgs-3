From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sat, 01 Jul 2017 06:08:27 +0000
Message-ID: <27006.c312413502@nixpkgs.nixlore.dev>
In-Reply-To: <27006@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#issuecomment-312413502
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now doesn't have any runtime problems (the problem I mentioned before was on both Ubuntu and NixOS btw). I added a simple execution of the program as a test. I couldn't get the default `installCheck` phase to work (maybe because of [this](https://github.com/NixOS/nixpkgs/blob/20d31d7f49513121dfb2484cccb4b246f050e682/pkgs/development/interpreters/python/mk-python-derivation.nix#L72-L73)?), so I just put in a custom `testPhase` which gets run at the very end.

This package is done as far as I can tell. There are some issues when running certain protocols, but I'm 99.9% sure this is a bug in the package and has nothing to do with Nix.
