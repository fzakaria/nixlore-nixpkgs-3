From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minor documentation nitpick: Python development mode
Date: Mon, 17 Sep 2018 11:55:05 +0000
Message-ID: <46775.c421984164@nixpkgs.nixlore.dev>
In-Reply-To: <46775@nixpkgs.nixlore.dev>
References: <46775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46775#issuecomment-421984164
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the name of the Nix file is not important – you can use any name and then run `nix-shell yourfile.nix`. I would guess the important thing is that you ran the shell (that is `$IN_NIX_SHELL` environment variable is set) but I do not see any relevant mentions of `develop` in nixpkgs.

`buildPythonApplication` does basically the same thing as `buildPythonPackage` so it makes sense that they work similarly:

https://github.com/NixOS/nixpkgs/blob/f86e309a9415049d6b0e4ad67fcf16f80e8b087d/pkgs/top-level/python-packages.nix#L54-L67
