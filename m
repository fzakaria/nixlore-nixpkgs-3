From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallels-guest.nix is broken
Date: Thu, 31 Dec 2020 20:48:07 +0000
Message-ID: <31882.c753131827@nixpkgs.nixlore.dev>
In-Reply-To: <31882@nixpkgs.nixlore.dev>
References: <31882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31882#issuecomment-753131827
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who are interested, I've managed to install Parallels Tools 16 under Linux kernel 5.9. File sharing should be working via `/media/psf`. 

However, features such as clipboard sharing or drag-and-drop seem to be broken. I tried to run `prlcp` under a FHS environment, but `/var/log/parallels.log` still reports `Platform X11 (1) unsupported`. Also, the mouse cursor became invisible after loading the `prlvideo` driver, so I decided not to load it.

Anyway, you can find the modified files [here](https://github.com/wegank/nixos-config/tree/main/hardware/parallels-unfree). Hope this helps.
