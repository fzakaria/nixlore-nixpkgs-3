From: "d3rped" <d3rped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.postfix.{aliasFiles/mapFiles} fails if the file is not owned by root
Date: Wed, 28 Aug 2019 14:39:40 +0000
Message-ID: <67630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67630
X-GitHub-Login: d3rped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running postmap/postalias on a linked file that is not owned by root fails with:
`postalias: fatal: open aliases.db: Permission denied`

**To Reproduce**
Steps to reproduce the behavior:
1. `echo "postmaster: root" > aliases`
2. `chown SOME_USER aliases`
3. `ln -s aliases aliases_linked`
4. `nix run nixpkgs.postfix -c posalias aliases` # Works
5. `nix run nixpkgs.postfix -c posalias aliases_linked` # Does not work

**Expected behavior**
alias.db/map.db should be created.

**Additional context**
First thought this was security related, still persists after not using a hardened kernel + disabled audit service and so on

**Solution:**
We can either:
Check the files permission (and or whether it is in the nix store) and if it is not owned by root:
either copy it to postfix's conf folder or /tmp and change its owner or temporarily change the original files owner. (or maybe something else)
It's pretty easy to fix, I'd say copying it into postfix's conf folder seems most sensible.
Maybe something like [this](https://github.com/d3rped/nixpkgs/commit/db977a2649b7026b781d825d8a5c37e2b66b17e7).
Just tried it (only built the pre-start script and ran it manually) and it works~
Btw. does postfix re-generate it's .db files on a reload?  If so then that's a problem....

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.10-hardened, NixOS, 19.03.173385.5b1522155d9 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(derped): `"nixos-19.09pre184359.73392e79aa6, nixos-stable-19.03.173052.aef662d2eb5"`
 - channels(root): `"nixos-19.03.173385.5b1522155d9, nixos-stable-19.03.173385.5b1522155d9, nixos-unstable-19.09pre190786.7a4a8e00898"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67630
