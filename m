From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh-5.4.2 eats unterminated line in command output
Date: Thu, 05 Oct 2017 09:40:36 +0000
Message-ID: <30121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30121
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Here is what I get with zsh-5.4.2:

```
root@nixos> echo -n "abc\ndef"
abc
```

It's very confusing, if a program outputs a single unterminated error message and then exits.

With zsh-5.3.1, everything is fine:

```
root@nixos> echo -n "abc\ndef"
abc
def%
```

### Steps to reproduce

Install `zsh` in nixos, run `zsh`, execute a command that outputs an unterminated line.

## Technical details

* System: 17.09.1502.19879836d1 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1502.19879836d1
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30121
