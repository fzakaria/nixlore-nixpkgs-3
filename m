From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: monero cannot connect to ledger s
Date: Thu, 21 Nov 2019 14:27:30 +0000
Message-ID: <73867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73867
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**

ledger firmware 1.5.5 monero 1.3.1

plug in ledger nano s, open monero, run `monero-wallet-cli` and open wallet

this error appears

```
This is the command line monero wallet. It needs to connect to a monero
daemon to work correctly.
WARNING: Do not reuse your Monero keys on another fork, UNLESS this fork has key reuse mitigations built in. Doing so will harm your privacy.

Monero 'Carbon Chamaeleon' (v0.15.0.0-unknown)
Logging to monero-wallet-cli.log
WARNING: You may not have a high enough lockable memory limit, see ulimit -l
Wallet password: 
Error: failed to load wallet: Wrong Device Status : SW=6930 (EXPECT=9000, MASK=ffff)
```

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```
[thedavidmeister@nixos:~]$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.11, NixOS, 20.03pre-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos, 65edeb8633de16792a84195f77a6b4ea408e2608.tar.gz"`
 - channels(thedavidmeister): `"nixos-19.09pre185176.1036dc66416"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73867
