From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.emacs.{enable, install} do not work
Date: Mon, 23 Sep 2019 17:35:31 +0000
Message-ID: <69287.c534204072@nixpkgs.nixlore.dev>
In-Reply-To: <69287@nixpkgs.nixlore.dev>
References: <69287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69287#issuecomment-534204072
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On d484f2b7fc0834a068e8ace851faa449a03963f5 I couldn't reproduce the systemd service not working or existing. And this was under a GTK environment.

https://github.com/NixOS/nixpkgs/commit/cc125810cb4f305c5bcee937648ff3704f13c472#diff-754738b9bf80ce26b4b69e5e7216cb28 should have been a no-op because that exact environment variable was set in a different module, just now globally https://github.com/NixOS/nixpkgs/blob/58f090cc7b92edfee8c390b5a131a1417273c590/nixos/modules/programs/environment.nix#L24.

What environment are you using emacs under?
