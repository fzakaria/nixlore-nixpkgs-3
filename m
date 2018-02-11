From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox Extension Pack checksum mismatch
Date: Sun, 11 Feb 2018 14:46:04 +0000
Message-ID: <34846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34846
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

VirtualBox build crashes with error on extension pack SHA checksum mismatch.

```
VBoxExtPackHelperApp: error: The extension pack file has changed (SHA-256 mismatch)
VBoxExtPackHelperApp: info: Validating extension pack '/nix/store/6dq7gw9a87kwa2k6d9q2x0xf8y7cgh1c-Oracle_VM_VirtualBox_Extension_Pack-5.1.32-120294.vbox-extpack' ('Oracle VM VirtualBox Extension Pack')...
rcExit=1
builder for ‘/nix/store/66l7lb17h15dh09b6djqnf5i8dgfvcaq-virtualbox-5.1.32.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/dldswdagfc4sv225vsb4jj3snj0v9wcx-nixos-system-ckopo-nix-17.09.2987.59890bb1351.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/dldswdagfc4sv225vsb4jj3snj0v9wcx-nixos-system-ckopo-nix-17.09.2987.59890bb1351.drv’ failed
```

Extension pack file was prefetched using a link provided by license message and its checksum matches with [site-listed](https://www.virtualbox.org/download/hashes/5.1.32/SHA256SUMS). 

```
21258910250c89f6d7062cd96e53a8d855e9f8bb6a011c18de760dc5b869c68e  /nix/store/6dq7gw9a87kwa2k6d9q2x0xf8y7cgh1c-Oracle_VM_VirtualBox_Extension_Pack-5.1.32-120294.vbox-extpack
```

### Steps to reproduce

 - have this in your `configuration.nix`
 ```
virtualisation.virtualbox.host.enable = true;
nixpkgs.config.virtualbox.enableExtensionPack = true;
```
 - run `# nixos-rebuild switch` (has done it with `--upgrade` key)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.78, NixOS, 17.09.2905.c1d9aff56e0 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2987.59890bb1351"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34846
