From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: leksah doesnt build on master
Date: Wed, 04 Oct 2017 16:43:18 +0000
Message-ID: <30087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30087
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was able to make it successfully build by running the following
```
[clever@amd-nixos:~/apps/nixpkgs]$ nix-build -E 'with import ./. {}; leksah.override { ghcWithPackages = (haskellPackages.override { overrides = self: super: { ltk = haskell.lib.doJailbreak super.ltk; leksah-server = haskell.lib.dontCheck super.leksah-server; leksah = haskell.lib.doJailbreak super.leksah; }; }).ghcWithPackages; }'
```
it looks like `haskellPackages.ltk` and `haskellPackages.leksah` need to be jailbroken, and `haskellPackages.leksah-server` either needs tests fixed, or disabled

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30087
