From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv, bash: fixing info pages and stuff
Date: Sun, 25 Feb 2018 22:14:51 +0000
Message-ID: <35071.c368350096@nixpkgs.nixlore.dev>
In-Reply-To: <35071@nixpkgs.nixlore.dev>
References: <35071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35071#issuecomment-368350096
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. Also made both Linux and Darwin use the same naming scheme (i.e. renamed "stdenv" to "stdenv-linux" too). Now you can see that every bootstrap stage on Darwin gets rebuilt twice. Again, this happens even before this patchset (and it was easy to see before, its just I didn't look) and I have no idea why.

I did not try to rebuild the Darwin stdenv since I don't own anything made by Apple. But the changes are pretty trivial.
