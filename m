From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-setup (occ): nextcloud is not installed
Date: Mon, 08 Oct 2018 13:02:39 +0000
Message-ID: <48045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48045
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried a basic Nextcloud setup via NixOps but cannot get `nextcloud-setup` to finish:
```
systemd[1]: Starting nextcloud-setup.service...
sudo[31851]:     root : TTY=unknown ; PWD=/nix/store/0lmlypcb049nan7lvddy3nc7qr62gi4c-nextcloud-14.0.1 ; USER=nextcloud ; ENV=NEXTCLOUD_CONFIG_DIR=/data/nextcloud/config ; COMMAND=/nix/store/1cspcgbvmgnsf3y940rjxb6asbb5hzd8-php-7.1.22/bin/php -c /nix/store/gk2qihy5m6qhj6rx3x3vv2aypvax2n9m-php.ini occ upgrade
sudo[31851]: pam_unix(sudo:session): session opened for user nextcloud by (uid=0)
vgckadk50sc88hjsri77iy090rb5bxrv-unit-script-nextcloud-setup-start[31845]: Nextcloud is not installed - only a limited number of commands are available
vgckadk50sc88hjsri77iy090rb5bxrv-unit-script-nextcloud-setup-start[31845]:
vgckadk50sc88hjsri77iy090rb5bxrv-unit-script-nextcloud-setup-start[31845]:   Command "upgrade" is not defined.
vgckadk50sc88hjsri77iy090rb5bxrv-unit-script-nextcloud-setup-start[31845]:
sudo[31851]: pam_unix(sudo:session): session closed for user nextcloud
systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
systemd[1]: Failed to start nextcloud-setup.service.
```
The same configuration works in a nixos-container... except I use the `config.adminpassFile` option, then the same error occurs.

### Steps to reproduce
```nix
services.nextcloud = {
  enable = true;
  hostName = "nextcloud.mydomain.net";
  nginx.enable = true;
  config.adminpass = "secret";
};
```
## Technical details

NixOps build machine
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 19.03pre154487.0a7e258012b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre154487.0a7e258012b"`
 - channels(dermetfan): `"nixos-17.09-17.09.3263.9e1d8b74706, nixos-small-18.03pre119573.30f6d630f1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
NixOps target machine
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 19.03pre154487.0a7e258012b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(hydra): `"nixpkgs-18.03pre116432.263185aa68"`
 - channels(root): `"nixos-19.03pre154487.0a7e258012b"`
 - channels(dermetfan): `""`
 - channels(hydra-queue-runner): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48045
