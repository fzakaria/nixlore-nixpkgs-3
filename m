From: "RumataEstor" <RumataEstor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VBoxClient --clipboard terminates silently
Date: Mon, 29 Jul 2019 03:55:21 +0000
Message-ID: <65542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65542
X-GitHub-Login: RumataEstor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm running NixOS as a VirtualBox guest on Windows 10. Around a week ago I think I upgraded NixOS and also VirtualBox to version 6.0.10. Can't say for sure which of those caused the issue in the subject but it results in no clipboard integration between the guest and host systems.

**To Reproduce**
Hopefully it's reproducible with:
VirtualBox 6.0.10 r132072
NixOS channel manifest [ { meta = { }; name = "nixos-19.09pre186563.b5f5c97f7d6"; out = { outPath = "/nix/store/lzl6l2kg3ary8nmsdspsfyfqibz47k98-nixos-19.09pre186563.b5f5c97f7d6"; }; outPath = "/nix/store/lzl6l2kg3ary8nmsdspsfyfqibz47k98-nixos-19.09pre186563.b5f5c97f7d6"; outputs = [ "out" ]; system = "x86_64-linux"; type = "derivation"; } ]

Execute "VBoxClient --clipboard -d; echo $?" and see it terminates immediately with success.

**Expected behavior**
The "VBoxClient --clipboard" must not terminate but should stay and process clipboard events.

**Additional context**
Add any other context about the problem here.

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.60, NixOS, 19.09pre186563.b5f5c97f7d6 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre186563.b5f5c97f7d6"`
 - channels(rumata): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65542
