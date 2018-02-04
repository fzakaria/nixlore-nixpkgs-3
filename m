From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs as a service: set EDITOR in tty and set VISUAL
Date: Sun, 04 Feb 2018 09:25:59 +0000
Message-ID: <34467.c362893228@nixpkgs.nixlore.dev>
In-Reply-To: <34467@nixpkgs.nixlore.dev>
References: <34467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34467#issuecomment-362893228
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion is to unset and forget about `VISUAL` because it's not necessary. `git commit` will use `EDITOR` -- if it's set.

We have a [NixOS test case](https://github.com/NixOS/nixpkgs/blob/7e0b231b5386ce8c2b88f204621e318a361b8fa2/nixos/tests/emacs-daemon.nix) that specifically checks for correct setting of the `EDITOR` variable. How does your setup differ from this?
