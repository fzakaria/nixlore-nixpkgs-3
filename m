From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wyrd: missing dependency on remind
Date: Sun, 19 Nov 2017 19:29:03 +0000
Message-ID: <31837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31837
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
"wyrd" is a frontend for "remind"; it's useless without "remind" installed.
But "remind" is not automatically installed by "wyrd".

So, I suggest to add a dependency from wyrd to remind, to remind is automatically installed when installing wyrd.

### Steps to reproduce

> $ nix-env -i wyrd
> installing ‘wyrd-1.4.6’
> ...
> $ wyrd
> -> Error in reminders file: "/bin/sh: installing ‘wyrd-1.4.6’remind: command not found"                                                                                                                     
> $ nix-env -i remind
> installing ‘remind-3.1.15’
> ...
> $ wyrd
> -> works

## Technical details

- system: `"x86_64-linux"`
- host os: `Linux 4.9.56, NixOS, 17.09.2075.ac35504065 (Hummingbird)`
- version: `nix-env (Nix) 1.11.15`
- channels(root): `"nixos-17.09.2075.ac35504065"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31837
