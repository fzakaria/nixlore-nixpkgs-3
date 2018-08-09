From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: patch wrong st-0.7 terminfo
Date: Thu, 09 Aug 2018 06:00:18 +0000
Message-ID: <44811.c411646224@nixpkgs.nixlore.dev>
In-Reply-To: <44811@nixpkgs.nixlore.dev>
References: <44811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44811#issuecomment-411646224
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has this patch been submitted/accepted by ncurses upstream? Is there an upstream ncurses issue we can reference?

> which resulted in tmux crashing if it is used within st and neovim
is started inside.  Which is my use case with nix on debian8. On nixos
the issue can't be reproduced as the terminfo database out of
/run/current-system is also used, which contains ncurses 6.0
on my system.

Sounds like a rather specific combination of things is needed to trigger this bug. I'm not sure whether this warrants using an unofficial patch for such a crucial package.
