From: "rouanth" <rouanth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python.pkgs.scikitlearn: Can't install on i686
Date: Sat, 30 Dec 2017 14:16:40 +0000
Message-ID: <33202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33202
X-GitHub-Login: rouanth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/scikitlearn/default.nix#L11
specifies that `scikitlearn` shouldn't be installed on i686. But the issue that is referenced as the rationale has been closed for a long time, and it seems that there should be no problems with installing the package on i686. Either way, the comment on why the package doesn't work on i686 is obsolete.
### Steps to reproduce

Try to install `scikitlearn` using any available method. For example, include
```
environment.systemPackages = with pkgs; [
(python.withPackages(ps: with ps; [scikitlearn]))
]
```
in `configuration.nix` and run `nixos-rebuild switch`.

## Technical details

```
 - system: `"i686-linux"`
 - host os: `Linux 4.9.71, NixOS, 17.09.2476.53e6d671a96 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(roots): `"nixos-17.09.2484.3aec59c99ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33202
