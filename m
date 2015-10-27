From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim: usable defaults
Date: Tue, 27 Oct 2015 16:36:58 +0000
Message-ID: <10233.c151561819@nixpkgs.nixlore.dev>
In-Reply-To: <10233@nixpkgs.nixlore.dev>
References: <10233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10233#issuecomment-151561819
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an alternative, I just switched to neovim entirely. It comes with sensible defaults baked in without the need to ship a default file. I would propose using neovim as a default editor instead of vim, as they have put in the effort to ship good defaults and we would not have to do that.

On-topic, I would recommend providing sane defaults for vim. This is already done for zsh with programs.zsh.enable and I don't see why vim should be any different. Also, Arch Linux actually does ship a defaults file in the vim-runtime package in /usr/share/vim/vimfiles/archlinux.vim - it's only 5 or 6 settings, but they make vim considerably more user-friendly. I definitely missed them when switching.

Failing that, I think it would be wise to at least have a programs.vim.enable option that sets up sane defaults, and just copy defaults from another distro (e.g. Arch), for users that just want vim to work without creating a complex configuration.
