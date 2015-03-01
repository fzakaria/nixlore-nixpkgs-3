From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng: ghcjs: webkitgtk is broken
Date: Sun, 01 Mar 2015 13:45:41 +0000
Message-ID: <6598.c76597289@nixpkgs.nixlore.dev>
In-Reply-To: <6598@nixpkgs.nixlore.dev>
References: <6598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6598#issuecomment-76597289
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manpages, afaik, ghcjs-dom doesn't work quite right on this repository.  Try out https://github.com/ryantrinkle/ghcjs-setup.  If you're on linux or NixOS, it should drop you into a shell with both ghc 7.10 and ghcjs 0.1.0 (based on 7.10), and if you add ghcjs-dom to the list here: https://github.com/ryantrinkle/ghcjs-setup/blob/870b72a6599b4d9d516ff13acc44620e40921b55/shell.nix#L4 you will be able to use it in the resulting environment.

Bear in mind that if you are using NixOS, my script won't be able to add the binary cache for you (because that requires root privileges).  You'll need to add https://ryantrinkle.com:5443/ to your nix.binaryCaches in /etc/nixos/configuration.nix by hand - otherwise you'll end up spending 4 hours building instead of 10 minutes downloading.

BTW, any help reporting bugs or cleaning up ghcjs-setup to be merged upstream would be greatly appreciated!
