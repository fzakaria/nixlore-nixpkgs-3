From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: install samba package
Date: Mon, 15 Jul 2019 19:20:21 +0000
Message-ID: <64683.c511534621@nixpkgs.nixlore.dev>
In-Reply-To: <64683@nixpkgs.nixlore.dev>
References: <64683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64683#issuecomment-511534621
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, what would be the difference between different types of users here, as I'm not sure there is a way to have tools from `pkgs.samba` in `PATH` for a user `admin1` and not have them for some `user2` on the same machine (barring installation via `nix-env`)?
When I'm enabling a samba server service I'd usually need `smbpasswd`, so I'd add `samba` to the nix configuration file and it would be in the `PATH` of other users of my server anyway.
Having `smbpasswd` available after enabling samba server service seems less confusing and more convenient than doing `nix-shell` or `nix run`.
