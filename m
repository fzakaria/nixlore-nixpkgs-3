From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: unpacks from remote if filename contains colon / --force-local should be default
Date: Sun, 29 Jul 2018 22:08:21 +0000
Message-ID: <44213.c408709650@nixpkgs.nixlore.dev>
In-Reply-To: <44213@nixpkgs.nixlore.dev>
References: <44213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44213#issuecomment-408709650
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the problem with tar is serious and that this kind of patch may be the least painful way to resolve it. Very few people know about tar's rmt path behavior or `--force-local`, which is almost never used. There are no usages of `--force-local` in nixpkgs, for example, even in places where the filenames are [not obviously safe](https://github.com/NixOS/nixpkgs/blob/326f51427932fe03302444734410a329c6a86a2b/pkgs/development/compilers/fpc/binary-builder.sh). Turning off rmt paths by default and inverting the option to `--allow-remote` will protect users from tar's rmt path behavior, while adding minimal burden to the  smaller number of remote magtape protocol users. Such users, for example, can add a `tar` wrapper script to their `PATH` that adds an `--allow-remote` argument. I realize this may be an annoying surprise for a few, but the tar behavior is bad enough that it makes sense to protect everyone else by default.
