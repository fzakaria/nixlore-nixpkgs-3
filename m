From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] VIM: module
Date: Sat, 04 Mar 2017 13:43:02 +0000
Message-ID: <23089.c284152188@nixpkgs.nixlore.dev>
In-Reply-To: <23089@nixpkgs.nixlore.dev>
References: <23089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23089#issuecomment-284152188
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think nixos/modules/programs/vim.nix should be deprecated and then
removed.

Reason:

I can tolerate a separate for Emacs because that module implements user
systemd thing that runs "emacs --daemon" (KISS principle asks "Duuude,
why won't you just `emacs --daemon` to your .xsession?" but, alas,
systemd is far from KISS already). Vim AFAIK has no such thing.

Current nixos/modules/programs/vim.nix is 24 lines while its `config`
section is just two. Feels like useless cruft that slows down nixos
evaluation.
