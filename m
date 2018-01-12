From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [emacs] No longer able to use melpaUnstable from nixos-unstable in a stable Emacs
Date: Fri, 12 Jan 2018 11:18:10 +0000
Message-ID: <33777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33777
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Previously, one could do:

```nix
{
  myEmacs = (pkgs.emacsPackagesNgGen pkgs.emacs25).emacsWithPackages (epkgs:
    # MELPA Unstable @ NixOS Unstable (bleedingest edge)
    (with (pkgs.nixos-unstable.emacsPackagesNgGen base).melpaPackages; [
      dante
      hayoo
    ])
    ++
    (with epkgs.melpaStablePackages; [
      # … regular stable packages here …
    ])
  );
}
```

Now, this fails with:

```
*-dante-emacs-*/nix-support/setup-hook: line 10: addEnvHooks: command not found
```

Cf. https://github.com/michalrus/dotfiles/commit/e6882789cd0c685b1e35df67e78e0e936c4269f7 — it worked on 1bc288591ea4fe3159b7630dcd2b57733d80a2ff, doesn’t work anymore on f607771d0f5e4fa905afff1c772febd9f3103e1a.

How to do it now?

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.75, NixOS, 17.09.2683.360089b3521 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2683.360089b3521"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33777
