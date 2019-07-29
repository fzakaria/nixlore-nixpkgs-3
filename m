From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix store on nilfs2 does not work out of the box
Date: Mon, 29 Jul 2019 10:02:35 +0000
Message-ID: <65548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65548
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using nilfs2 as file system for the nix store, and found that I had to manually add `initrd.kernelModules = [ "nilfs2" ]` to my system configuration to make it work.

**Expected behavior**
The filesystem type should be auto detected and the kernel module injected into the `initrd` without having to manually specify it.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.2, NixOS, 19.09pre186563.b5f5c97f7d6 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre186820.bf39fc17d46"`
 - channels(pantarhei): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65548
