From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: add config option to generate global vimrc
Date: Mon, 02 Jun 2014 13:44:39 +0000
Message-ID: <959.c44838174@nixpkgs.nixlore.dev>
In-Reply-To: <959@nixpkgs.nixlore.dev>
References: <959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/959#issuecomment-44838174
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, no, because the VIM variable must point to vim's share directory, which not only contains the vimrc file but also contains other vim files... the wrapper actually copies vim's entire $out/ directory into vimwrapper's $out, so that vim can find those files.

However, if we patch vim to use /etc/vim/vimrc (instead of $VIM/vimrc, which in nixpkgs, is equal to vim's $out/share/vim/vimrc) I think users from other operating systems can just create the vimrc file in /etc/vim and not even worry about setting VIM.

I will work on this and create a new pull request once I make sure it works.
