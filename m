From: "voanhduy1512" <voanhduy1512@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build emacs from source
Date: Sun, 21 Oct 2018 22:21:30 +0000
Message-ID: <48802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48802
X-GitHub-Login: voanhduy1512
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I try to build emacs from source using nix but autoconf is missing when i do `nix-shell '<nixpkgs>' -A emac`

### Steps to reproduce
```
git clone https://git.savannah.gnu.org/git/emacs.git
cd emacs
nix-shell '<nixpkgs>' -A emac
./autogen.sh
```
Error
```
./autogen.sh

Checking whether you have the necessary tools...
(Read INSTALL.REPO for more details on building Emacs)
Checking for autoconf (need at least version 2.65) ... missing

Building Emacs from the repository requires the following specialized programs:
autoconf (minimum version 2.65)

Your system seems to be missing the following tool(s):
autoconf (missing)
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.0.0, macOS 10.14`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(anhduy): `"nixpkgs-19.03pre155614.ac7bf94f6df"`
 - nixpkgs: `/Users/anhduy/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48802
