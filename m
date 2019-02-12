From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-nspawn can not start nixos-on-nixos
Date: Tue, 12 Feb 2019 11:20:08 +0000
Message-ID: <40367.c462721401@nixpkgs.nixlore.dev>
In-Reply-To: <40367@nixpkgs.nixlore.dev>
References: <40367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40367#issuecomment-462721401
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Being able to `systemd-nspawn` random system closures from the nix-store seems to be a cool idea :-)

My `nixos-system-nixos-*` has a .`/init` present - I wonder why we do have `boot.loader.initScript.enable`  at all, and don't just move `./init` to `./sbin/init`…

I'm not really sure if it's wise to teach our systemd-nspawn to look at `./init` too if we can just move the init to a standard location.

cc @fpletz @Mic92 @arianvp
