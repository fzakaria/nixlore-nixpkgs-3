From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something between 125ffff..d458029 broke xterm
Date: Tue, 26 Jul 2016 10:23:45 +0000
Message-ID: <17170.c235228857@nixpkgs.nixlore.dev>
In-Reply-To: <17170@nixpkgs.nixlore.dev>
References: <17170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17170#issuecomment-235228857
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, small update from me: I just experienced this issue again... I used `vim` on a xterm which does not include the mentioned compiletime flag. As it crashed, I tried `vim -u NORC` on the file - it worked. Then, I `:syn on` in vim and vim/xterm crashed.

If I use `nvim` and call `nvim -u NORC` it instantly crashes, though.
