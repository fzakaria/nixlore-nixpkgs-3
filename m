From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Peer certificate cannot be authenticated on openSUSE Tumbleweed
Date: Sun, 01 Apr 2018 05:42:22 +0000
Message-ID: <38284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38284
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I ran:

```bash
nix-channel --update
```

and I received:

```bash
unpacking channels...
warning: unable to download 'https://nixos.org/channels/nixpkgs-unstable': Peer certificate cannot be authenticated with given CA certificates (60); retrying in 264 ms
warning: unable to download 'https://nixos.org/channels/nixpkgs-unstable': Peer certificate cannot be authenticated with given CA certificates (60); retrying in 602 ms
...
```

(all that changes in the lines after that is the time in ms)

I have tried running:

```bash
nix-channel --remove nixpkgs
nix-channel --update
nix-channel --add https://nixos.org/channels/nixpkgs-unstable
nix-channel --update
```

in the hope that would fix this issue but it did not.


### Steps to reproduce
On a freshly installed openSUSE Tumbleweed system (if relevant I used the installer to set up the system with a plain ext4 file system, GNOME desktop, 100GB disk space, swap space and EFI partition) run:

```bash
curl https://nixos.org/nix/install | sh
```

to install Nix and then just run:

```bash
nix-channel --update
```

and voilà the issue appears. If relevant:

```bash
zypper se certificates
```

returns:

```bash
S  | Name                                  | Summary                                                                       | Type   
---+---------------------------------------+-------------------------------------------------------------------------------+--------
i  | ca-certificates                       | Utilities for system wide CA certificate installation                         | package
i+ | ca-certificates-cacert                | CAcert root certificates                                                      | package
i  | ca-certificates-mozilla               | CA certificates for OpenSSL                                                   | package
   | ca-certificates-steamtricks           | Provides /etc/ssl/certs/ca-certificates.crt                                   | package
i+ | check-create-certificate              | A non-interactive script that creates an SSL certificate if it does not exist | package
   | ghc-amazonka-certificatemanager       | Amazon Certificate Manager SDK                                                | package
   | ghc-amazonka-certificatemanager-devel | Haskell amazonka-certificatemanager library development files                 | package
```

thereby showing I have the `ca-certificates`, `ca-certificates-cacert` and `ca-certificates-mozilla` packages installed. 

# Technical details
`nix-shell -p nix-info --run "nix-info -m"` returns:

```bash
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:13
```

which I suspect is relevant. I've searched other issues and is it true that ~/.nixpkgs should be a clone of this repo? Please forgive me if this issue belongs at NixOS/nix. 

**EDIT:**
I have tried running:

```bash
export NIX_PATH=$HOME/.nixpkgs
```

before running the nix channel update command and I still get this same error, even though ~/.nixpkgs is a git clone of this repo.

Thanks for your time,
Brenton

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38284
