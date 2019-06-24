From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: use ssh-keysign from PATH
Date: Mon, 24 Jun 2019 17:09:11 +0000
Message-ID: <63585.c505097732@nixpkgs.nixlore.dev>
In-Reply-To: <63585@nixpkgs.nixlore.dev>
References: <63585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63585#issuecomment-505097732
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra
> I'd prefer not adding setuid binaries unless it's absolutely necessary.

I'm quite purposely not enabling the setuid wrapper by default, and unless we're committing to "host-based authentication doesn't work on NixOS", it is indeed necessary. If we're committing to making functionality unusable for the sake of decreasing the SUID binary count, I'd rather start with [gnome-keyring-daemon](https://github.com/NixOS/nixpkgs/blob/dce97daeda9ec110be55456fd2e3be57aed2ba71/pkgs/desktops/gnome-3/core/gnome-keyring/default.nix#L55) than OpenSSH, and review [all the others](https://search.nix.gsc.io/?q=%2Frun%2Fwrappers&i=nope&files=^pkgs%2F.*&repos=NixOS-nixpkgs).

It's also worth noting that even *with* the wrapper enabled, it is entirely inactive without `EnableSSHKeysign yes` in *global* `ssh_config`.
