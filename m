From: "alisonjenkins" <alisonjenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BD+ decoding library does not work
Date: Thu, 20 Jun 2024 17:00:06 +0000
Message-ID: <75646.c2181149542@nixpkgs.nixlore.dev>
In-Reply-To: <75646@nixpkgs.nixlore.dev>
References: <75646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75646#issuecomment-2181149542
X-GitHub-Login: alisonjenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In addition to AACS and BD+ you might need some databases. One can find these on the Internet. Here is an example script: https://github.com/puppylinux-woof-CE/woof-CE/blob/849a9faa7ea8cac74e04d04e4f99f4425652c26b/woof-code/rootfs-skeleton/usr/local/bin/bdplayback_aacs

Right so I just figured out what my problem was thanks to looking at the script. It turns out that the capitalization of the keydb matters (makes sense due to case sensitive file names on Linux).

The file has to be called `~/.config/aacs/KEYDB.cfg` or else it will not work (I was previously trying with `~/.config/aacs/KEYDB.cfg`.
