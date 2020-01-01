From: "fourdragons" <fourdragons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage does not remove systemd-boot entries
Date: Wed, 01 Jan 2020 06:56:25 +0000
Message-ID: <51834.c570028491@nixpkgs.nixlore.dev>
In-Reply-To: <51834@nixpkgs.nixlore.dev>
References: <51834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51834#issuecomment-570028491
X-GitHub-Login: fourdragons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-rebuild switch isn't removing entries for me. I've tried everything I can think of. Even deleting the entries in /boot/loader/entries/ manually. They just come back on next rebuild.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.6, NixOS, 19.09.1693.eab4ee0c27c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1693.eab4ee0c27c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Edit: Upon further testing, it appears that it just won't remove ones I've named via the -p switch. So how does one remove those entries?
