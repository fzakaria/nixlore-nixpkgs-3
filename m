From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux module broken
Date: Sun, 11 Mar 2018 11:55:30 +0000
Message-ID: <36648.c372109570@nixpkgs.nixlore.dev>
In-Reply-To: <36648@nixpkgs.nixlore.dev>
References: <36648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36648#issuecomment-372109570
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that in the absence of `XDG_RUNTIME_DIR`, `${XDG_RUNTIME_DIR:-"/run/user/\$(id -u)"}` expands to `/run/user/$(id -u)`, *not* to `/run/user/1000`. I don't really care about the details of how we solve it.

As for the module vs wrapper thing, I'm in favour of removing the module and replacing it with some machinery to generate a wrapper. So rather than
```
programs.tmux = {
  enable = true;
  extraConfig = ''
    bind-key foo bar baz
    set -g quux quuux
  '';
};
```
You'd do
```
environment.systemPackages = [(
  pkgs.tmux.withConfig {
    extraConfig = ''
      bind-key foo bar baz
      set -g quux quuux
    '';
  })];
```
(modulo some changes with naming?)
This pattern already exists with programs such as [vim](https://nixos.org/nixpkgs/manual/#users-guide-to-vim-pluginsaddonsbundlesscripts-in-nixpkgs) and [emacs](https://nixos.org/nixpkgs/manual/#sec-emacs-config).
