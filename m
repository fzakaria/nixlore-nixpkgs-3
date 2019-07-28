From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xdg: disable portals (again, again)
Date: Sun, 28 Jul 2019 18:03:51 +0000
Message-ID: <65449.c515782737@nixpkgs.nixlore.dev>
In-Reply-To: <65449@nixpkgs.nixlore.dev>
References: <65449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65449#issuecomment-515782737
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the reason for being off by default is that it increases the base closure size quite a bit. I think it was 300MiB?

It, at least, made the sd_image too big to generate on hydra, blocking channels.

The reason is that it brings some gnomey bits into the non-graphical images from having the option turned on by default.
