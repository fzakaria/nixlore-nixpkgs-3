From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.2.0 -> 0.2.1
Date: Mon, 27 Nov 2017 21:04:46 +0000
Message-ID: <31460.c347327502@nixpkgs.nixlore.dev>
In-Reply-To: <31460@nixpkgs.nixlore.dev>
References: <31460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31460#issuecomment-347327502
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes some rather weird terminal behaviour for me: for example, typing `:q` results in `:[2 qq` in my terminal (that's `\x1b[2 qq`). It turns out that this is caused by libvte not handling unrecognised escape codes properly, but `set guicursor=` in one's init.vim will disable the neovim feature that causes this issue to surface. This issue has already been fixed in upstream libvte, which I assume means it works fine with `gnome3.vte`, but our Terminator version still uses `gnome2.vte`.
