From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.1.1 -> 1.1.2
Date: Fri, 02 Feb 2018 12:17:00 +0000
Message-ID: <34516.c362571292@nixpkgs.nixlore.dev>
In-Reply-To: <34516@nixpkgs.nixlore.dev>
References: <34516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34516#issuecomment-362571292
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Packages in nixpkgs should bring all dependencies with them.

That would be nice, but it's not the Nixpkgs policy. Qt packages do not work unless installed. This is a [documented](https://nixos.org/nixpkgs/manual/#sec-language-qt) trade-off of the current design. The trade-off is: do applications work correctly when installed, or when run from the Nix store? The unfortunate decision by Qt to make everything a plugin makes it impossible to correctly support both. I am working on changes to make the trade-off more fine-grained. Ultimately, that will allow us to trade this problem for another.
