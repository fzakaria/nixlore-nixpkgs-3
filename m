From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nm-applet: activation of vpnc connection fails
Date: Thu, 19 Jul 2018 09:32:43 +0000
Message-ID: <43806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43806
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
With latest nixpkgs-unstable, I get the following error message when enabling a vpnc connection:

> VPN Connection activation failed: (org.freedesktop.NetworkManager.UnknownDevice) Cannot specify device when activating VPN

manually setting it up via `nmcli con up $name` works. 

### Steps to reproduce
 - nixos-rebuild switch into nixpkgs-unstable channel.
 - Configure a VPN connection
 - Try to activate it through `nm-applet`.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.6, NixOS, 18.09.git.b3af2cd (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"home-manager, nixos-18.09pre145524.2a8a5533d18"`
warning: Nix search path entry '/home/flokli/.nix-defexpr/channels' does not exist, ignoring
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Possibly related to #43087.
/cc @jtojnar @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43806
