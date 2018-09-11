From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Channels are not setup correctly in 18.09 OVA
Date: Tue, 11 Sep 2018 18:45:47 +0000
Message-ID: <46536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46536
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Running the virtualbox image for NixOS 18.09, hit this usability issue.

### Steps to reproduce

1. Download the .ova file from 
https://releases.nixos.org/nixos/18.09/nixos-18.09beta78.6f3bd5db2f4/nixos-18.09beta78.6f3bd5db2f4-x86_64-linux.ova
2. Start it up in VirtualBox.
3. Once logged in, open a Konsole.
4. Run ```nix run nixos.firefox -c firefox```.

This results in:

```
error: attribute 'nixos' in selection path 'nixos.firefox' not found
```

On the other hand running this works as expected:

```
nix run firefox -f /nix/var/nix/profiles/per-user/root/channels/nixos -c firefox
```

## Technical details

Default NIX_PATH:

```
[demo@nixos:~]$ echo $NIX_PATH
/home/demo/.nix-defexpr/channels:nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46536
