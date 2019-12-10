From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUDA based derivations are not available in cache
Date: Tue, 10 Dec 2019 21:21:51 +0000
Message-ID: <75460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75460
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Installing tensorflow or pytorch with CUDA support enabled makes Nix compile from source every time.

**To Reproduce**
`nix-shell -p "python3.withPackages (ps: [ps.pytorchWithCuda])" `

**Expected behavior**
The package should not do a full recompilation.

**Additional context**
Pytorch and tensorflow take an extremely long time to compile.

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m                                                                         ~
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.87, NixOS, 20.03pre204199.3140fa89c51 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(arsleust): `"home-manager"`
 - channels(root): `"nixos-20.03pre204199.3140fa89c51"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75460
