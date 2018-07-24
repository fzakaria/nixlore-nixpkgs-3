From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs-package updates: No propagation of pname as default to ename for self-declared packages
Date: Tue, 24 Jul 2018 06:57:33 +0000
Message-ID: <44049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44049
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After upgrading to https://github.com/NixOS/nixpkgs/blob/0015c34f9c1be8776a3ca86d2ce86b3304c34525/pkgs/build-support/emacs/melpa.nix#L16, i get the following error message for self-declared packages like `find-file-in-project` and `pdf-tools`:
```
builder for '/nix/store/k0j7g3n0dn8mfvsa0qckzrqm49h33jbb-emacs-find-file-in-project-3.5.drv' failed with exit code 25
5; last 9 log lines:                                                                                                
  unpacking sources
  unpacking source archive /nix/store/cnlff99n4dq6l3kfrqxil67vcjxgvi38-source
  source root is source
  patching sources
  configuring
  no configure script, doing nothing
  building
  installing
  Opening input file: No such file or directory, /private/tmp/nix-build-emacs-find-file-in-project-3.5.drv-0/packages
/-3.5.tar 
```

## Technical details
```
nix-shell -p nix-info --run "nix-info -m"                                                                                                                             
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.6.0, macOS 10.13.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixpkgs-18.03pre116939.d7d774deea"`
 - channels(ptsirakidis): `""`
 - nixpkgs: `/Users/ptsirakidis/projects/ptsirakidis/nix-config/nixpkgs`
```

cc @ttuegel & @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44049
