From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nss lookups on many non-NixOS distros broken after glibc upgrade (whoami: "cannot find name for user ID", openssh (ssh): "no user exists for uid", emacs: "user has no home directory")
Date: Wed, 15 Nov 2017 14:15:43 +0000
Message-ID: <31700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31700
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

E.g. Arch Linux has this in `/etc/nsswitch.conf`:
````
passwd: compat mymachines systemd
````

... but `libnss_compat` is no longer included with glibc (it's apparently at https://github.com/thkukuk/libnss_compat instead).

### Steps to reproduce

````
$ nix-build -A coreutils
$ ./result/bin/whoami
./result/bin/whoami: cannot find name for user ID 1000
````
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.53-1-lts, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(tmtynkky): `"nixpkgs-18.03pre120393.eac38d0b1e"`
 - nixpkgs: `/home/tmtynkky/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31700
