From: "hhomar" <hhomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnupg: No passphrase prompt with pinentry-tty
Date: Mon, 15 Oct 2018 18:55:13 +0000
Message-ID: <48480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48480
X-GitHub-Login: hhomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since upgrading to 18.09, I have been unable to use pinentry-tty/pinentry-curses to
enter my passphrase for encrypted files. pinentry-gtk2 works fine.

The GPG_TTY environment that determines what terminal to use to display the passphrase is set to:
```bash
$ echo $GPG_TTY
not a tty
```

I did a git bisect and traced the problem back to the following commit:

commit 0cf3e0ba00fa6e6a5a8d434f1c1e4ab27ea37887
nixos/shells: avoid overriding the environment for child shells

The environment variable GPG_TTY is set using:
```
export GPG_TTY=$(tty)
```

Initially this will result in the variable being set to "not a tty". As child shells no longer
source system.build.setEnvironment, GPG_TTY is never set to a correct value such as /dev/pts/0.

I think the fix is to change [gnupg.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/gnupg.nix#L80) to not set GPG_TTY in environment.extraInit but in environment.interactiveShellInit.

I've tested it locally and it seems to work fine. I can submit a patch if this looks ok.

### Steps to reproduce

```bash
programs.gnupg.agent.enable = true;
```

Set pinentry-program in ~/.gnupg/gpg-agent.conf to pinentry-tty e.g.
```bash
pinentry-program /nix/store/vw7g3fs3rybdfijqap5zssiylskrvziz-pinentry-1.1.0/bin/pinentry-tty
```

Attempt to decrypt something that requires a passphrase e.g.
```bash
gpg2 -d ~/test.gpg
```

There is no prompt to enter the passphrase.

## Technical details

- system: `"x86_64-linux"`
- host os: `Linux 4.18.13, NixOS, 18.09.git.ce2715b (Jellyfish)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.1.1`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48480
