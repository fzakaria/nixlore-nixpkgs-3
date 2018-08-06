From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tmuxPlugins: expose mkDerivation for creating a TMUX plugins
Date: Mon, 06 Aug 2018 17:48:22 +0000
Message-ID: <44560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44560
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Expose buildTmuxPlugin so users can use it in their overlays.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```
$ nix repl .
Welcome to Nix version 2.0.4. Type :? for help.
Loading '.'...
Added 9270 variables.
nix-repl> p = tmuxPlugins.fzf-tmux-url
nix-repl> p.rtp
"/nix/store/k3v0vvfkw9kkirf0k5gdiz8kqvrj8i3i-tmuxplugin-fzf-tmux-url/share/tmux-plugins/fzf-tmux-url/fzf-url.tmux"
nix-repl> tmuxPlugins.mkDerivation
«lambda @ /code/opensource/stories/nixpkgs-export-buildtmuxplugin/src/github.com/NixOS/nixpkgs/pkgs/misc/tmux-plugins/default.nix:50:18»
nix-repl> p = tmuxPlugins.mkDerivation {pluginName = "better-mouse-mode"; rtpFilePath = "scroll_copy_mode.tmux"; src = fetchgit { url = "https://github.com/NHDaly/tmux-better-mouse-mode"; rev = "aa59077c635ab21b251bd8cb4dc24c415e64a58e"; sha256 = "06346ih3hzwszhkj25g4xv5av7292s6sdbrdpx39p0n3kgf5mwww"; }; }
nix-repl> p.rtp
"/nix/store/xc09w6w3lj52fbcpjhs61q0dwyxki5i9-tmuxplugin-better-mouse-mode/share/tmux-plugins/better-mouse-mode/scroll_copy_mode.tmux"
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44560
base-commit: 6b573157644352f712b4f5484cff286d9803efb9
