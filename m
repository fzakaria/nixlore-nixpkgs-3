From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-twilio: disable test suite
Date: Sat, 07 May 2016 17:18:30 +0000
Message-ID: <15291.c217653021@nixpkgs.nixlore.dev>
In-Reply-To: <15291@nixpkgs.nixlore.dev>
References: <15291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15291#issuecomment-217653021
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the test suite is designed in a way so that we cannot run it in Nixpkgs -- which seems to be the case here --, then it's better to disable it in `cabal2nix`. That will work for all versions of the package, whereas the override we have in this PR applies only to whatever version we currently use by default in default package set; other versions that might exist will still fail. Not sure whether that's a problem or not.
