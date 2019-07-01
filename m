From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport "Improve composability of mkShell" to release-19.03
Date: Mon, 01 Jul 2019 12:16:48 +0000
Message-ID: <63718.c507240192@nixpkgs.nixlore.dev>
In-Reply-To: <63718@nixpkgs.nixlore.dev>
References: <63718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63718#issuecomment-507240192
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I know this is stretching it and I agree this has a risk of introducing a regression for someone relying on the old behaviour not adding more `shellHooks` to their nix-shell.

It broke our setup at least. This is effectively an API change, and not one I would expect to have to deal with during a normal update. :-)

Edit: We basically did the composing of multiple hooks ourself, and threw a list of a single string after `pkgs.mkshell`'s `shellHook` attribute.
