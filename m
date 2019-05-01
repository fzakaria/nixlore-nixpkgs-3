From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error setting facl: Operation not permitted returned trying to USB redirect in GNOME Boxes
Date: Wed, 01 May 2019 06:36:01 +0000
Message-ID: <60594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60594
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cannot USB forward to a VM in GNOME Boxes. Console returned 

```
(gnome-boxes:9974): GSpice-WARNING **: 23:31:04.839: pa_context_connect() failed: Connection refused
spice-client-glib-usb-helper: Error setting facl: Operation not permitted
```

### Steps to reproduce

1. Install `gnome3.gnome-boxes` in `environment.systemPackages`
2. Add the following to `configuration.nix`:

```nix
	security.polkit.enable = true;
```

3. Run `gnome-boxes`, install a VM and go to Properties
4. USB forward, error returned in console, Boxes said failed.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.36, NixOS, 19.03.172392.6d7ed964296 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(diamond): `"nixpkgs-19.09pre177248.ed1b59a98e7"`
 - channels(root): `"nixos-19.03.172392.6d7ed964296, nixpkgs-19.09pre177248.ed1b59a98e7"`
 - nixpkgs: `/home/diamond/.nix-defexpr/channels/nixpkgs`

My `configuration.nix` file: https://gitlab.com/diamondburned/dotfiles/blob/master/Scripts/nix/configuration.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60594
