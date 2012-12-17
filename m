From: "Davorak" <Davorak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hidden state with vim_configurable package
Date: Mon, 17 Dec 2012 22:16:38 +0000
Message-ID: <220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220
X-GitHub-Login: Davorak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I expected:
I installed vim_configurable and I should have expected python to work arrording shlevy it is on by default. 

What I got:
What I got was pythong did not work either :python print "hi" or plugins that needed python.

What I expected:
After getting python working by adding vim.python=true; to .nixpkgs/config.nix.  I expected removing vim.python=true; would remove vim's access to python after nix-env -i vim_configurable.

What I got:
Vim still had access to python.

The step below demonstrate the above and an additional difference between my nixos 1.1pre2714... and nix 1.1 on ubuntu.

Nixpkgs "remembers" vim.python=true; after it is removed form .nixpkgs/config.nix

Reproduced in NixOS on VMware and nix on Ubuntu:
Each invocation of vim happens in a new shell created after the nix-env install is finished.
- nix-env -i vim_configurable.
  *\* Vim can not access python test by  :python print "Hi" in vim. Should result in error.
- Add vim.python=true;  to .nixpkgs/config.nix
- nix-env -i vim_configurable.
  *\* Vim can now access python test by  :python print "Hi" in vim.
- nix-env -e vim_configurable.
- Remove vim.python-true; in .nixpkgs/config.nix
- nix-env -i vim_configurable
  *\* Vim can still access python test by  :python print "Hi" in vim.
- Add vim.python=false;  to .nixpkgs/config.nix
- nix-env -i vim_configurable.
  *\* Vim can not access python test by  :python print "Hi" in vim. -> "Sorry, the command is not available in this version
- remove vim.python=false;  in .nixpkgs/config.nix
- nix-env -i vim_configurable.
  *\*  :python print "Hi" in vim. -> 
  (ubuntu nix 1.0: vim crashes and gives error report)
  (nixos 1.1pre2714_2f3f413: vim has acces to python)
- Add vim.python=true;  to .nixpkgs/config.nix
- nix-env -i vim_configurable.
  *\*  :python print "Hi" in vim. -> 
  (ubuntu nix 1.0: vim crashes and gives error report)
  (nixos 1.1pre2714_2f3f413: vim has acces to python)

There is some some state that is saved in-between installs which seems undesirable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220
