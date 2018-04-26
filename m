From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure image needs to configure `sudo` to be password-less
Date: Thu, 26 Apr 2018 05:07:57 +0000
Message-ID: <39523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39523
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The image generated for Azure does not configure sudo to be password-less. When users create VMs with an SSH key only, they are then unable to elevate via `sudo`.


### Steps to reproduce
Boot an Azure VM without an admin password, attempt to use `sudo`.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
warning: Nix search path entry ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs’ does not exist, ignoring
warning: Nix search path entry ‘/nix/var/nix/profiles/per-user/root/channels’ does not exist, ignoring
error: file ‘nixpkgs’ was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:13
```

(It's using the only public working NixOS image for Azure, which is: https://nixos.blob.core.windows.net/images/nixos-image-16.09.1694.019dcc3-x86_64-linux.vhd)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39523
