From: "rqcy" <rqcy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PATH not set in mksh (or sh) over non-interactive SSH connection
Date: Fri, 21 Apr 2017 22:13:18 +0000
Message-ID: <25100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25100
X-GitHub-Login: rqcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a user with `shell = "/run/current-system/sw/bin/mksh"` and
openssh enabled.

I'm not able to execute almost any command with:

    ssh nixhost command

e.g.,

    $ ssh nixhost ls
    mksh: ls: not found

because PATH env variable does not seem to be set correctly:

    $ ssh nixhost 'echo $PATH'
    /usr/bin:/bin:/usr/sbin:/sbin:/nix/store/wk90g951ybhh67qmbzq6g2y867356rcq-openssh-7.4p1/bin

It's particularly problematic for git-fetch:

    $ git fetch me@nixhost:some/repo
    mksh: git-upload-pack: not found
    fatal: Could not read from remote repository.

    Please make sure you have the correct access rights
    and the repository exists.

There's the same issue with `sh`, but `zsh` and `bash` seem to work
correctly.

### Steps to reproduce

1. Set mksh as the loging shell
2. Enable openssh
3. Execute non-interactively a command over ssh: `ssh nixhost ls`

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

      $ nixos-version
      17.03.1016.c558d093ab (Gorilla)

* Nix version: (run `nix-env --version`)

      $ nix-env --version
      nix-env (Nix) 1.11.8

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25100
