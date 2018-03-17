From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No manual entry for nixos-rebuild without the nixos manual service enabled
Date: Sat, 17 Mar 2018 23:56:10 +0000
Message-ID: <37282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37282
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The manual entry for `nixos-rebuild` is missing without enabling the NixOS manual service. The reference manuals for all standard Nix and NixOS tools should be available by default and access to them should be unrelated to the generation of a customized manual. For example, I want access to all reference manuals, but I do not want the overhead of generating customized manuals, since I prefer to check the online manuals anyway.

### Steps to reproduce

In your `configuration.nix`:
```
services.nixosManual.enable = false;
```

Gives the following result: 
```
> man nixos-rebuild
No manual entry for nixos-rebuild
```

While this in your `configuration.nix`:
```
services.nixosManual.enable = true;
```

Gives the following result: 
```
> man nixos-rebuild
...
NAME
       nixos-rebuild - reconfigure a NixOS machine
...
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.116, NixOS, 17.09.git.4daffb9 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0` (from nixos-unstable around 5 Mar)
 - channels(root): `""`
 - channels(matthijs): `""`
 - nixpkgs: `/wheel/fork/nixpkgs` (nixos-17.09 around 22 Feb)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37282
