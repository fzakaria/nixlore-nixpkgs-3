From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fujitsu Touchpad works only while ZFS supported
Date: Fri, 15 Feb 2019 08:10:00 +0000
Message-ID: <55806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55806
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The touchpad on a Fujitsu Lifebook U748 works only with

```
boot.supportedFilesystems = [ "zfs" ];
```

configured.

### Steps to reproduce

* Install NixOS on Fujitsu Lifebook U748
* Be surprised that the touchpad doesn't work
* Add `boot.supportedFilesystems = [ "zfs" ];` to the `configuration.nix`
* Now also add `networking.hostId = lib.mkDefault "8425e349";` because it doesn't build otherwise
* Now it works, but why?

## Technical details: `nix-shell -p nix-info --run "nix-info -m"`

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 18.09.2137.168cbb39691 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2137.168cbb39691"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

## Further remarks
This is *not* a joke.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55806
