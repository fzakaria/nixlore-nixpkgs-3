From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Something between 125ffff..d458029 broke xterm
Date: Fri, 22 Jul 2016 09:23:01 +0000
Message-ID: <17170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17170
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I submitted a bug report in https://github.com/NixOS/nixpkgs/issues/17158, then in https://github.com/neovim/neovim/issues/5101 because I thought it would be neovim which crashes, but it wasn't. It was xterm.

I start xterm through i3 with (from my `~/.i3/config`):

```
bindsym Mod4+Return exec xterm -bg grey18 -fg grey90
```

When I then open a file with nvim, xterm crashes (I do not believe anymore that nvim crashes, because the xterm gets killed as well and I cannot think of any reason why a crashing nvim would kill a xterm). This _also_ happens when setting `:set ft=mail` in nvim, for some reasons. It might also happen with other filetypes. Here goes my ftplugin for `mail`, for completeness:

``` viml
" mails
" -----
setlocal textwidth=70
setlocal wrap

setlocal fo=aw

set colorcolumn=71
```

I `nixos-rebuild switch --rollback`ed to my generation `121`, which was at unstable channel with commit   125ffff - I was on generation `122` with commit d458029 before. Everything worked again (that's why nixos is awesome, guys! :tada: ).

I diffed the nixpkgs tree between this commits. The only change to the definition of the xterm package itself is a98ae8e1526055c347409540d3d5c9dd104b81cb. **Can someone test xterm with reverted a98ae8e1526055c347409540d3d5c9dd104b81cb - to check whether this is the issue?** (I'm in the hot phase of my bachelors thesis and cannot do this right now).

If I use `git diff 125ffff..d458029` there are a _lot_ of changes which might affect xterm as well... so I'm not sure whether a98ae8e1526055c347409540d3d5c9dd104b81cb is the issue here.
### Steps to reproduce
1. Be on nixos-unstable at commit d458029
2. Open xterm via i3 with `bindsym Mod4+Return exec xterm -bg grey18 -fg grey90` (It doesn't crash when you open an xterm via a commandline call in your already opened xterm, even if you pass the same parameters :curly_loop: )
3. Open a file with `nvim` (aliased to `vim` for me): `nvim some_existing_file`.
4. If the above doesn't work, try to `set ft=mail` in nvim.
## Technical details
- System: 16.09pre86979.d458029 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre86979.d458029"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17170
