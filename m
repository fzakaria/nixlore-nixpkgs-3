From: "expelledboy" <expelledboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tmux Copy/Paste/Scroll in Darwin
Date: Wed, 23 Oct 2019 12:42:16 +0000
Message-ID: <71810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71810
X-GitHub-Login: expelledboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I am failing to get copy-paste and scrolling mouse behaviors working under nix. Granted I am very fresh to nix, and attempting an install on my mac, but I have honestly been hacking away at this for 2 days.

**To Reproduce**

I have Alactritty installed using `brew cask install alactritty`.

Which I configure using `home-manager` to use tmux.
```nix
  xdg.configFile = {
    "alacritty/alacritty.yml".text = ''
      shell:
        # Use nix installed tmux.
        program: ${pkgs.tmux}/bin/tmux

      ${builtins.readFile ./alacritty.yml}
    '';
  };
```
I configure tmux with the `tmux-yank` plugin.
```nix
  programs.tmux = {
    enable = true;

    # Use vim keybinding in copy mode.
    keyMode = "vi";

    plugins = with pkgs.tmuxPlugins; [
      yank
    ];

    extraConfig = ''
      # Use zsh as the default shell without installing it in the user.
      set-option -g default-shell "${pkgs.zsh}/bin/zsh"
      set-option -g default-command "${pkgs.reattach-to-user-namespace}/bin/reattach-to-user-namespace -l ${pkgs.zsh}/bin/zsh"

      ${builtins.readFile ./tmux.conf}
    '';
  };
```
This is what can be found in `tmux.conf`
```tmux
# Mouse mode on
set -g terminal-overrides 'xterm*:smcup@:rmcup@'
set -g mouse on
```
Install `neovim` with appropriate plugins for tmux integration.
```nix
  # Configure vim.
  programs.neovim = {
    plugins = with pkgs.vimPlugins; [
      # Tmux integration.
      vim-tmux-focus-events
      vim-tmux-navigator
      vim-tmux-clipboard
    ];
  }
```
**Expected behavior**

- Mouse scroll up in at zsh prompt to enter tmux copy mode.
  Highlight text to copy selection into system clipboard.
- Mouse scroll up in command like `man tree` to scroll buffer.
- Mouse scroll up in vim to move vim cursor.
- Highlight text while in vim to copy selection into system clipboard.

**Metadata**

As a side note, I am getting the following error when running the suggested command for nix-info:
```sh
nix run nixpkgs.nix-info -c nix-info -m
Assertion failed: (size_ < capacity_), function push_back, file src/libexpr/attr-set.hh, line 54.
```
But jumping into a nix-shell -p nix-info, here is the meta:

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(anthony): `"home-manager, nixpkgs-20.03pre196811.7818f30cc4b"`
 - nixpkgs: `/Users/anthony/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71810
