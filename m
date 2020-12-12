From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many systemd units are not-found after fresh install
Date: Sat, 12 Dec 2020 20:26:22 +0000
Message-ID: <88597.c743828355@nixpkgs.nixlore.dev>
In-Reply-To: <88597@nixpkgs.nixlore.dev>
References: <88597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88597#issuecomment-743828355
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datafoo The whole zfs-* dependencies seem to be coming from the zfs package itself - I'd encourage opening bug reports there, or re-creating these units in `nixos/modules/tasks/filesystems/zfs.nix`, and having them conditionally on the corresponding services to be enabled.

I just opened https://github.com/NixOS/nixpkgs/pull/106787, which fixes the other occurence.
