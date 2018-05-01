From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [18.03] Apache fails to start: httpd-pre-start invalid user
Date: Tue, 01 May 2018 21:43:42 +0000
Message-ID: <39838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39838
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While trying to create a container running apache, I run into the following error when trying to start the container:

```
May 01 21:19:56 www1 systemd[1]: Starting Apache HTTPD...
May 01 21:19:56 www1 httpd-pre-start[1841]: chown: invalid user: ‘root.container’
May 01 21:19:56 www1 systemd[1]: httpd.service: Control process exited, code=exited status=1
May 01 21:19:56 www1 systemd[1]: httpd.service: Failed with result 'exit-code'.
May 01 21:19:56 www1 systemd[1]: Failed to start Apache HTTPD.
```

Looking at `nixos/modules/services/web-servers/apache-httpd/default.nix` I see two chown expressions using a period delimiter between user and group instead of a colon.


https://github.com/NixOS/nixpkgs/blob/527781ebc4137d9e6cda6dd21ab0dd776f8582d5/nixos/modules/services/web-servers/apache-httpd/default.nix#L708  

https://github.com/NixOS/nixpkgs/blob/527781ebc4137d9e6cda6dd21ab0dd776f8582d5/nixos/modules/services/web-servers/apache-httpd/default.nix#L711

### Steps to reproduce

```nix
# /etc/nixos/configuration.nix
{ config, pkgs, ... }:

{
  imports =
    [ ./containers/www1.nix
    ];

   # ...

  users.extraUsers.container = {
    uid = 9999;
    shell = "/run/current-system/sw/bin/nologin";
  };

  users.extraGroups.container.gid = 9999;

  system.stateVersion = "17.09";
}
```

```nix
# /etc/nixos/containers/www1.nix
{ config, pkgs, ... }:

{
  containers.www1 = {
    autoStart = true;

    bindMounts = {
      "/var/www" = {
        hostPath = "/var/containers/www1/public";
      };
    };

    config = { config, pkgs, ... }: {
      networking.firewall = {
        enable = true;
        allowedTCPPorts = [ 80 ];
      };

      services.httpd = {
        enable = true;
        adminAddr = "admin@example.com";

        user = "container";
        group = "container";

        documentRoot = "/var/www";
        hostName = "test";
      };
    };
  };
}
```

```
# mkdir -p /var/containers/www1/public
# chown -R 9999:9999 /var/containers/www1
# nixos-rebuild switch
# machinectl shell root@www1
> www1# journalctl -e
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.37, NixOS, 18.03.132164.6473360dc7d (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(boxofrox): `""`
 - channels(root): `"nixos-18.03.132164.6473360dc7d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39838
