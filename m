From: "countoren" <countoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimUtils.buildVimPluginFrom2Nix throw error: infinite recursion encountered, at undefined position
Date: Fri, 13 Jul 2018 02:06:10 +0000
Message-ID: <43455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43455
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

vim utils buildVimPluginFrom2Nix throw error: infinite recursion encountered, at undefined position
in nix-repl

### Steps to reproduce

this is my [config.nix]( https://github.com/countoren/nixpkgs/blob/835a6de55c6f4ecf536ee3cd6b29d4556b955a72/config.nix) .
in nix-repl :
```
nix-repl> :l <nixpkgs>       
nix-repl> vimUtils.buildVimPluginFrom2Nix { name = "vim-wombat-2017-12-22"; src = fetchFromGitHub { owner = "vim-scripts"; repo = "wombat256.vim"; rev = "8734ba45dcf5e38c4d2686b35c94f9fcb30427e2"; sha256 = "01fdvfwdfqn5xi88lfanb4lb6jmn1ma6wq6d9jj2x7qamdbpvsrg"; }; dependencies = []; }
```
returns:

`error: infinite recursion encountered, at undefined position`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43455
