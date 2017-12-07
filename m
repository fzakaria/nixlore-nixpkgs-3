From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.3.2 -> 2.3.3
Date: Thu, 07 Dec 2017 22:26:35 +0000
Message-ID: <32323.c350113670@nixpkgs.nixlore.dev>
In-Reply-To: <32323@nixpkgs.nixlore.dev>
References: <32323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32323#issuecomment-350113670
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@caugner I'm not sure, do you use gnome 3?  Have you tried using `pkgs.gnome3.libgnome_keyring` like in ` https://github.com/eqyiel/nixos-config/blob/ceb9a0d4b1bb7f003702dcd3ebd94f157ff3155a/pkgs/overrides.nix#L16

If I had to guess, I would say there may be a difference between `pkgs.libgnome_keyring` and `pkgs.gnome3.libgnome_keyring`:
https://github.com/NixOS/nixpkgs/blob/c3818426b8aaba8b10e0b1eb7e6101352790c404/pkgs/top-level/all-packages.nix#L9176-L9177

Maybe only one of them is configured to be aware of the Gnome keyring or something.
