From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Startx displayManager doesn't pass xserverArgs to X
Date: Wed, 29 Jul 2020 16:56:22 +0000
Message-ID: <80198.c665782134@nixpkgs.nixlore.dev>
In-Reply-To: <80198@nixpkgs.nixlore.dev>
References: <80198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80198#issuecomment-665782134
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When using the default display manager, gpg does launch a X pinentry dialog. If I use startx it does use a curses pinentry, and it shouldn't.

Depending on your configuration changes that might be due to [this logic of the NixOS module](https://github.com/NixOS/nixpkgs/blob/500d695aac9ea67195812f309890a911fbc96bda/nixos/modules/programs/gnupg.nix#L11) (which is a bit flawed as it's only an approximation).
