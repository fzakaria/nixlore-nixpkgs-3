From: "oleks" <oleks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Okular: Unable to open (Drawing|Annotating)Tools XML
Date: Sun, 11 Feb 2018 10:34:38 +0000
Message-ID: <34837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34837
X-GitHub-Login: oleks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Having listed Okular in [my `/etc/nixos/configuration.nix`](https://github.com/oleks/chaika-nixos/blob/master/configuration.nix), without specifying KDE as my desktop environment, I am unable to open the Drawing and Annotating tools in Okular.

The errors reported to standard error are:
```
Unable to open DrawingTools XML definition
Unable to open AnnotatingTools XML definition
```
Looking at the `strace`, I see that it is looking for `drawingtools.xml` and `tools.xml`, respectively, at the following paths:
```
$HOME/.local/share/okular/
/run/opengl-driver/share/okular/
/etc/per-user-pkgs/$USER/share/okular/
$HOME/.nix-profile/share/okular/
/nix/var/nix/profiles/default/share/okular/
/run/current-system/sw/share/okular/
```

This might be related to the now closed #30977.

### Steps to reproduce

My NixOS configuration is [here](https://github.com/oleks/chaika-nixos/blob/master/configuration.nix).

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.78, NixOS, 17.09.2964.3e349a2b98b (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2964.3e349a2b98b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34837
