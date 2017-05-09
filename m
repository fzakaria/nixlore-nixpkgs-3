From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3 config generation uses absolute path for dmenu_run in nix store
Date: Tue, 09 May 2017 19:37:37 +0000
Message-ID: <25633.c300278155@nixpkgs.nixlore.dev>
In-Reply-To: <25633@nixpkgs.nixlore.dev>
References: <25633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25633#issuecomment-300278155
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also affects `i3status`.

There was a thread on the ML as well: [[Nix-dev] paths in user's i3 configs broken by upgrade](https://mailman.science.uu.nl/pipermail/nix-dev/2017-April/023326.html).

IMHO we should revert #12873 and introduce the following option: `services.xserver.windowManager.i3.extraPackages` defaulting to `with pkgs; [ dmenu i3status i3lock ]` (`i3lock` is optional but why not...).
