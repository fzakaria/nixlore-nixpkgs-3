From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Sat, 02 Feb 2019 15:36:30 +0000
Message-ID: <54585.c459974375@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-459974375
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the code and found that VAM already says everything which is required:
```
Dependency chain: tlib < vim-addon-completion < vim-addon-nix
```
So the problem is the name missmatch 'vim_tlib' vs tlib.

vim-pi meant to be a 'package name index' for vim packages - but not many people joined.
So either we have to rename 'vim_tlib' to 'tlib' in nix or 'tlib' to 'vim_tlib' in the dependency files.
