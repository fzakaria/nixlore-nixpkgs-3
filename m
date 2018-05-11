From: "MaCXyLo" <MaCXyLo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtual folders doesn't work on mate desktop
Date: Fri, 11 May 2018 09:49:23 +0000
Message-ID: <40331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40331
X-GitHub-Login: MaCXyLo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

if i click on the mate desktop on virtual folders...
"Could not display "computer:///", The file is of a unkown type
"Could not display "trash:///", The file is of a unkown type
"Could not display "network:///", Caja cannot handle "network" locations.

However, when i fix the virtual folders with the lower configuration, mate is not able to handle the links for fresh mounted directories. 

It's also not possible to access workgroups over the "Browse Network" link. 

### Steps to reproduce

defined several things in the configuration.nix file:
```
services.xserver.desktopManager.mate.enable = true;

environment.systemPackages = with pkgs; {
 cifs-utils gvfs samba
};

nixpkgs.config.packageOverrides = pkgs: {
 mate = pkgs.mate // {
   gvfs = pkgs.gvfs;
};
};

environment.variables.GIO_EXTRA_MODULES = [ "${pkgs.mate.gvfs}/lib/gio/modules" ];

services.samba = {
  enable = true;
  securityType = "user";
  extraConfig = ''
    workgroup = WORKGROUP
    server string = smbnix
    netbios name = smbnix
    security = user
    guest account = nobody
    map to guest = bad user
  '';
};

networking.firewall.enable = true;
networking.firewall.allowPing = true;
networking.firewall.allowedTCPPorts = [ 445 139 ];
networking.firewall.allowedUDPPorts = [ 137 138 ];
```

## Technical details

```
[developer@nixos:/etc/nixos]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.38, NixOS, 18.03.132229.7cbf6ca1c84 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03"`
 - channels(developer): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40331
