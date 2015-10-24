From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: missing zsh completions
Date: Sat, 24 Oct 2015 09:30:30 +0000
Message-ID: <10572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10572
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some derivations install completions for zsh to `${out}/share/zsh/site-functions/` but there is no common place where they're linked (like default `/usr/local/share/zsh/site-functions` or `/usr/share/zsh/site-functions`).
As workaround I've added:

``` nix
    zsh.interactiveShellInit = ''
      fpath=(
       ${pkgs.systemd}/share/zsh/site-functions/
       ${pkgs.mpv}/share/zsh/site-functions/
       ${pkgs.pulseaudioLight}/share/zsh/site-functions/
       $fpath
      )
    '';
```

Another problem is: there is no completion for `man` command.

`nixos-version: 15.09.615.af3774a (Dingo)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10572
