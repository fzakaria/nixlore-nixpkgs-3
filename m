From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim: usable defaults
Date: Tue, 27 Oct 2015 22:45:24 +0000
Message-ID: <10233.c151666879@nixpkgs.nixlore.dev>
In-Reply-To: <10233@nixpkgs.nixlore.dev>
References: <10233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10233#issuecomment-151666879
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I don't use any plugins so I don't know about the existing NixOS infrastructure, but I also think that (n)vim plugins should be per-user and managed by a [nixuser](https://github.com/NixOS/nixpkgs/pull/9250) type system. Any extensive configuration like that is likely to be personal and I don't see the value in managing that at a system (NixOS) level.

`programs.zsh.enable` is different from `users.defaultUserShell`, which sets the default shell, and `users.users.<name?>.useDefaultShell`. Similarly, IMO a `programs.vim.enable` would default to false, would provide sane defaults (to be clear, change 5-6 settings and no plugins) if enabled, and would not set $EDITOR or $VISUAL; each user can do that individually if they want. I think this is a small enough scope to be valuable to add to NixOS; if this is something we are interested in, I would be willing to maintain that.
