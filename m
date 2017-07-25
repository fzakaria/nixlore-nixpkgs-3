From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: terminal command not working
Date: Tue, 25 Jul 2017 22:39:48 +0000
Message-ID: <27603.c317893733@nixpkgs.nixlore.dev>
In-Reply-To: <27603@nixpkgs.nixlore.dev>
References: <27603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27603#issuecomment-317893733
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `strace -e execve -o /tmp/trace nvim` and it opened neovim, then I ran `:terminal` and quit.
```
execve("/home/jake/.nix-profile/bin/nvim", ["nvim"], [/* 76 vars */]) = 0
execve("/nix/store/dgw1anawj5hma1sab1bp5v7h7rvan4kd-neovim-0.1.7/bin/.nvim-wrapped", ["/home/jake/.nix-profile/bin/nvim", "--cmd", "let g:python_host_prog='/nix/sto"..., "--cmd", "let g:python3_host_prog='/nix/st"...], [/* 75 vars */]) = 0
+++ exited with 0 +++
```
