From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon: strip /nixpkgs from nixpkgs channel
Date: Mon, 21 May 2018 21:45:43 +0000
Message-ID: <40016.c390792651@nixpkgs.nixlore.dev>
In-Reply-To: <40016@nixpkgs.nixlore.dev>
References: <40016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40016#issuecomment-390792651
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locations that do have `nixpkgs -> .` symlink:

* https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz

Locations that don't (currently broken for `nix-channel`, fixed by this patch):

* https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz
* https://nixos.org/channels/nixpkgs-unstable/nixexprs.tar.xz
* https://github.com/NixOS/nixpkgs/archive/master.tar.gz

This seems to be a safe change to me, because it only normalizes the first case. For this change to cause breakage, there should be a nixpkgs channel that has `nixpkgs/` directory that it is something other than `nixpkgs -> .` symlink.
