From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: removed useless terminfo wrapping
Date: Sat, 18 Oct 2014 14:27:40 +0000
Message-ID: <4581.c59615722@nixpkgs.nixlore.dev>
In-Reply-To: <4581@nixpkgs.nixlore.dev>
References: <4581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4581#issuecomment-59615722
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using custom terminfo has never worked with this package.
Actually, my non-NixOS system tricked me into thinking that commit d815b900f40829f463e1a9b034e68b1333e2bf7a solved the issue, but it didn't, so I'm merely reverting it.

For more details: custom terminfo-s are located in `$user_environment/share/terminfo`. The commit d815b900f40829f463e1a9b034e68b1333e2bf7a looks up in `$tmux/share/terminfo`, which is incorrect.
As there can be no such thing as `$user_environment` in a derivation (from what I've been told in #nixos), the only way to have tmux find them is to manually set TERMINFO globally.

This was also pointed out in https://github.com/NixOS/nixpkgs/commit/d815b900f40829f463e1a9b034e68b1333e2bf7a#commitcomment-7991504 .
