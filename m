From: "mrkgnao" <mrkgnao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use cm-super with TeXLive
Date: Fri, 13 Dec 2019 19:30:45 +0000
Message-ID: <75612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75612
X-GitHub-Login: mrkgnao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Using the following TeXLive package in my `home-manager` configuration

```nix
  (pkgs.texlive.combine { 
    inherit (pkgs.texlive) 
    scheme-full
    cm-super;
  })
```

causes `cm-super` to not be available during compilation despite the TeXLive package being built/patched/wrapped locally (indicating that a cached package is not being used):

```
$ kpsewhich cm-super.sty

```

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.87, NixOS, 20.03pre204199.3140fa89c51 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre204199.3140fa89c51"`
 - channels(qq): `"home-manager, nixpkgs-20.03pre197053.d08a7431561"`
 - nixpkgs: `/home/qq/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75612
