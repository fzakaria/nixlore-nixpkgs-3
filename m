From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request: kiwix service?
Date: Fri, 16 Dec 2022 02:35:23 +0000
Message-ID: <35009.c1354099227@nixpkgs.nixlore.dev>
In-Reply-To: <35009@nixpkgs.nixlore.dev>
References: <35009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35009#issuecomment-1354099227
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `kiwix` package in nixpkgs doesn't provide kiwix-serve -- only kiwix-desktop.
see the above `kiwix-tools` PR if you want to use kiwix-serve.

i have kiwix-serve deployed experimentally to <https://w.uninsane.org/>.
the module i use to create the kiwix-serve service is viewable here: <https://git.uninsane.org/colin/nix-files/src/branch/master/modules/services/kiwix-serve.nix>.

if anyone wants to use this as a starting point for a nixos module, be my guest. should be pretty easy to lift it out of there, as it doesn't even reference anything else in my flake ATM. i'd do it now, but i'd have to learn about systemd hardening and stuff before i'd be comfortable upstreaming any new service.
