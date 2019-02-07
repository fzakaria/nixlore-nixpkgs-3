From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: issues with (neo)vim wrapper: skips parts of vim's initialization phase
Date: Thu, 07 Feb 2019 05:40:56 +0000
Message-ID: <55376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55376
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Wrapping the vimrc file breaks some expectations regarding (neo)vim initialization see vim's `:help initialization`: starting vim with `-u $myVimRC` means that the initialization process skips some (useful) parts like:
- vim won't set the variable $MYVIMRC as explained https://github.com/NixOS/nixpkgs/issues/34215
- vim skips loading folder-specific .vimrc / .nvimrc 

I plan to send a fix that loads the declarative vimrc via ` --cmd "source  $myVimRC"` instead.
The new behavior then loads the user config as well, which can be seen as impure or unwanted  (I think it is a plus). It could be worked around by generating a user vimrc with home-manager.

( or wrap $VIMINIT which has the best of both worlds).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55376
