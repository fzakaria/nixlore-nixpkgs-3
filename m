From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs: Fix TRAMP and enable nix-mode
Date: Mon, 21 Oct 2013 16:50:15 +0000
Message-ID: <1094.c26734552@nixpkgs.nixlore.dev>
In-Reply-To: <1094@nixpkgs.nixlore.dev>
References: <1094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1094#issuecomment-26734552
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this belongs to the emacs derivation.

`nix-mode.el` already includes the `auto-mode-alist` stuff, so you currently just need to `(require 'nix-mode)`. The wiki is outdated.
With some `;;;###autoload` declarations in nix-mode.el we should be able to get even rid of that. I'll give this a shot today or so.

As for the tramp-stuff, I'm not entirely sure if we should unconditionally add the path, but I can't exactly say why... so it's probably fine.
