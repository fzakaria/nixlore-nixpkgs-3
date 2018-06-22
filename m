From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stack overflow (possible infinite recursion) depending on type of git checkout
Date: Fri, 22 Jun 2018 15:35:35 +0000
Message-ID: <42379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42379
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm able to provoke an
```
error: stack overflow (possible infinite recursion)
```
based on wether I checked out my branch or checked out the current commit of that branch in my Nixpkgs fork. The Nix expressions do not change, but the error is magically very stable.

### Steps to reproduce

My setup is, that I manage my patches ontop of `nixos-18.03` in a branch called `custom-18.03`. Git staging area is empty. As this is my working system, it is sort of complex, but not fancy enough to explain any behaviour like this one. The patches I maintain are basically version bumps and some backports of packages only available on `nixos-unstable`.

I can reliably cycle (like 10 times in a row) between failure and success with this sequence:
```
[justin@maschine:~/nixpkgs]$ git checkout custom-18.03
Already on 'custom-18.03'
Your branch is up to date with 'ele/custom-18.03'.

[justin@maschine:~/nixpkgs]$ nixos-rebuild build -I nixos-config=/home/justin/git/infra/maschine/configuration.nix -I nixpkgs=/home/justin/nixpkgs/ --show-trace
building Nix...
building the system configuration...
error: stack overflow (possible infinite recursion)

[justin@maschine:~/nixpkgs]$ git checkout $(git rev-parse HEAD)
Note: checking out '0939751d7ee721ed9fd1e6fd4ae45abb1841f82b'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by performing another checkout.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -b with the checkout command again. Example:

  git checkout -b <new-branch-name>

HEAD is now at 0939751d7ee youtube-dl: use toPythonApplication (#40831)

[justin@maschine:~/nixpkgs]$ nixos-rebuild build -I nixos-config=/home/justin/git/infra/maschine/configuration.nix -I nixpkgs=/home/justin/nixpkgs/ --show-trace
building Nix...
building the system configuration...

[justin@maschine:~/nixpkgs]$
... start from the beginning
```
As you can see, my system evaluates without error, as long I don't checkout my branch, but its commit.

I understand that this is not a good starting point for debugging and I would be glad to provide an instruction being better reproducible. But as this error appears to be absolutely magically to me, I have no idea where to start symplifying the error. I do not even know, wether this is Nix or Nixpkgs related.

Would be glad if anyone could provide me with a hint where to start.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.03 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/home/justin/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42379
