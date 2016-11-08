From: "choochootrain" <choochootrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build Intellij IDEA
Date: Tue, 08 Nov 2016 06:07:00 +0000
Message-ID: <20248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20248
X-GitHub-Login: choochootrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Its not clear if this is the wrong way to do this or not, but I haven't been able to start a `nix-shell` with Intellj IDEA installed in it.

### Steps to reproduce
```
$ nix-shell -p idea --show-trace
error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘shell’ at /etc/nixos/nixpkgs/pkgs/build-support/trivial-builders.nix:10:14:
cannot coerce a set to a string, at /etc/nixos/nixpkgs/pkgs/build-support/trivial-builders.nix:10:14
```
## Technical details
```bash
$ nixos-version
17.03.git.fa4167c (Gorilla)

$ nix-env --version
nix-env (Nix) 1.11.4

$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03.git.fa4167c"
```
Same thing happens on master of nixpkgs.

If I could get a pointer on what I'm supposed to be looking at from this trace I can take a shot at this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20248
