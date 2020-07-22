From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/unifi controller: mongod crashes immediately (Raspberry Pi; aarch64)
Date: Wed, 22 Jul 2020 06:28:48 +0000
Message-ID: <75133.c662268759@nixpkgs.nixlore.dev>
In-Reply-To: <75133@nixpkgs.nixlore.dev>
References: <75133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75133#issuecomment-662268759
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just refactored my config and I think this might be fixed. I tested `$(nix-build ...nixos-unstable... -A mongodb)/bin/mongod` and it started. I removed this workaround and the controller still starts up.

As proof, in the workaround, mongodb is at version 3.4.10:  https://github.com/NixOS/nixpkgs/blob/3f4144c30a6351dd79b177328ec4dea03e2ce45f/pkgs/servers/nosql/mongodb/default.nix

And on my system, the controller is running and from `systemctl cat var-lib-unifi-bin.mount`:

```
...
What=/nix/store/b614d94didlhk1x6lfy5aiswjy1hh0mp-mongodb-3.4.24/bin
Where=/var/lib/unifi/bin
...
