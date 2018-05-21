From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-terminal: new windows doesn't inherit working directory of current terminal
Date: Mon, 21 May 2018 23:55:12 +0000
Message-ID: <40878.c390820048@nixpkgs.nixlore.dev>
In-Reply-To: <40878@nixpkgs.nixlore.dev>
References: <40878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40878#issuecomment-390820048
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The alternative might be to add something like the linked fish config to `gnome.nix`:
```nix
environment.interactiveShellInit = ''
  if [[ "$VTE_VERSION" > 3405 ]]; then
    source "${pkgs.gnome3.vte}/etc/profile.d/vte.sh"
  fi
'';
```

The `vte.sh` script checks if the shell isn't bash or zsh, so it should be safe to do so.

Did a quick test in a VM and it seems to do the trick.
