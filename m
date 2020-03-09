From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to run nix-shell
Date: Mon, 09 Mar 2020 13:27:35 +0000
Message-ID: <82149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82149
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Unable to run nix-shell

error in bash
```
echo $0
bash

 nix-shell -p git
The program ‘clear’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.busybox
  nix-env -iA nixos.ncurses
  nix-env -iA nixos.ncurses5
  nix-env -iA nixos.toybox

type clear
clear is /run/current-system/sw/bin/clear

ls -la /run/current-system/sw/bin/clear
lrwxrwxrwx 3 root root 74 Jan  1  1970 /run/current-system/sw/bin/clear -> /nix/store/my5v4x1n5568vgziyc63vmc97nk8ril9-ncurses-6.1-20190112/bin/clear

echo $PATH
/home/mudrii/bin:/run/wrappers/bin:/home/mudrii/.nix-profile/bin:/etc/profiles/per-user/mudrii/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/home/mudrii/go/bin
```

**To Reproduce**
running nix-shell
1.  nix-shell -p git
or
2.  nix-shell -p python3 
3. ...

**Expected behavior**
To get an isolated nix shell for development

**Metadata**
`nix-shell -p nix-info --run "nix-info -m"`
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.24, NixOS, 19.09.2220.92231f4f32f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"home-manager-19.09, nixos-19.09.2220.92231f4f32f, unstable-20.09pre215947.82b54d49066"`
 - channels(mudrii): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82149
