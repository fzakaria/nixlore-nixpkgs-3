From: "bryaan" <bryaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: assertion failed in sublime/default.nix
Date: Sun, 11 Feb 2018 09:18:05 +0000
Message-ID: <34832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34832
X-GitHub-Login: bryaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to install sublime on macos (High Sierra)

```bash
 $ nix-env -iA nixpkgs.funopsEnv --show-trace
installing ‘funopsEnv’
error: while evaluating the attribute ‘pkgs’ of the derivation ‘funopsEnv’ at /nix/store/k8mvnyc9fs9cywsxp0jpnk6wrgcf8v17-nixpkgs-18.03pre125635.846b5c42f19/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating ‘callPackageWith’ at /nix/store/k8mvnyc9fs9cywsxp0jpnk6wrgcf8v17-nixpkgs-18.03pre125635.846b5c42f19/nixpkgs/lib/customisation.nix:113:35, called from /nix/store/k8mvnyc9fs9cywsxp0jpnk6wrgcf8v17-nixpkgs-18.03pre125635.846b5c42f19/nixpkgs/pkgs/top-level/all-packages.nix:17133:13:
while evaluating ‘makeOverridable’ at /nix/store/k8mvnyc9fs9cywsxp0jpnk6wrgcf8v17-nixpkgs-18.03pre125635.846b5c42f19/nixpkgs/lib/customisation.nix:72:24, called from /nix/store/k8mvnyc9fs9cywsxp0jpnk6wrgcf8v17-nixpkgs-18.03pre125635.846b5c42f19/nixpkgs/lib/customisation.nix:117:8:
while evaluating anonymous function at /nix/store/k8mvnyc9fs9cywsxp0jpnk6wrgcf8v17-nixpkgs-18.03pre125635.846b5c42f19/nixpkgs/pkgs/applications/editors/sublime/default.nix:1:1, called from /nix/store/k8mvnyc9fs9cywsxp0jpnk6wrgcf8v17-nixpkgs-18.03pre125635.846b5c42f19/nixpkgs/lib/customisation.nix:74:12:
assertion failed at /nix/store/k8mvnyc9fs9cywsxp0jpnk6wrgcf8v17-nixpkgs-18.03pre125635.846b5c42f19/nixpkgs/pkgs/applications/editors/sublime/default.nix:5:1
```

Same thing a little easier to read:

```bash
 $ nix-env -iA nixpkgs.funopsEnv --show-trace
installing ‘funopsEnv’
error: while evaluating the attribute ‘pkgs’ of the derivation ‘funopsEnv’ at .../nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating ‘callPackageWith’ at .../nixpkgs/lib/customisation.nix:113:35, called from .../nixpkgs/pkgs/top-level/all-packages.nix:17133:13:
while evaluating ‘makeOverridable’ at .../nixpkgs/lib/customisation.nix:72:24, called from  .../nixpkgs/lib/customisation.nix:117:8:
while evaluating anonymous function at .../pkgs/applications/editors/sublime/default.nix:1:1, called from .../nixpkgs/lib/customisation.nix:74:12:
assertion failed at  .../nixpkgs/pkgs/applications/editors/sublime/default.nix:5:1
```

### Steps to reproduce

```nix
# ~/.nixpkgs/config.nix
{
  allowUnfree = true;
  packageOverrides = pkgs: with pkgs; {
    funopsEnv = with pkgs; buildEnv {
      name = "funopsEnv";
      paths = [
        sublime
      ];
    };
  };
}
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.4.0, macOS 10.13.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixpkgs-18.03pre125635.846b5c42f19"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34832
