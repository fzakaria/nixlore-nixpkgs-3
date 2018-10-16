From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running Docker image on a Mac
Date: Tue, 16 Oct 2018 15:29:06 +0000
Message-ID: <48572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48572
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I doubt this is a new issue, but I don't know how to fix it. 

Apparently I am dependent on shadow (because I use chown, I think) and I would like to be able to run some basic commands (that already work on Linux) on a Mac in a Docker container, but apparently that doesn't work. 

The whole point is that I just want to run a Linux software docker container (like running an Ubuntu container on a Mac). 

(This is running on a Mac with a single user install of Nix-2.13. )

```
error: Package ‘shadow-4.6’ in /nix/store/10vf4qkyqxw1rg3pfknraxqbapwpfhfd-nixpkgs-19.03pre155263.20c4986c4dd/nixpkgs/pkgs/os-specific/linux/shadow/default.nix:85 is not supported on ‘x86_64-apple-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

### Steps to reproduce
It's complicated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48572
