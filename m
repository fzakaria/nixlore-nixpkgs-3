From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: add config option to generate global vimrc
Date: Mon, 02 Jun 2014 13:21:25 +0000
Message-ID: <959.c44835748@nixpkgs.nixlore.dev>
In-Reply-To: <959@nixpkgs.nixlore.dev>
References: <959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/959#issuecomment-44835748
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I made a mistake, the default global location for vimrc is in /usr/share/vim. The wrapper works around this by starting vim with a VIM environment variable that points to $wrapperOut/share/vim.

I know Ubuntu uses /etc/vim/vimrc, so if we want to, I guess we can patch vim to look for /etc/vimrc instead.

Should I patch vim to use /etc/vimrc instead of /usr/share/vim/vimrc, then? And remove the wrapper, but create a module instead?
