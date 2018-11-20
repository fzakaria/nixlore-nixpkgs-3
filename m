From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache option AllowOverride slow when running inside declarative container
Date: Tue, 20 Nov 2018 19:34:35 +0000
Message-ID: <50854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50854
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running an Apache HTTP Server (`services.httpd`) inside a declarative container and using the option `AllowOverride All`, the response times are really slow.

### Steps to reproduce

* Set up a document root containing an `index.html` file, for example by executing:
```bash
mkdir -p ~/test-apache
echo "Hello, World!" > ~/test-apache/index.html
```
* Add the following to your `/etc/nixos/configuration.nix`, substituting your username into `<username>`:
```nix
  containers.webserver = {
    privateNetwork = true;
    hostAddress = "192.168.103.1";
    localAddress = "192.168.103.2";
    autoStart = true;
    bindMounts."/var/www".hostPath = "/home/<username>/test-apache";
    config = { config, pkgs, ... }: {
      services.httpd = {
        enable = true;
        adminAddr = "admin@example.com";
        documentRoot = "/var/www";
        extraConfig = ''
          <Directory "/var/www">
            AllowOverride All
          </Directory>
        '';
      };
      networking.firewall.enable = false;
    };
  };
```
* Execute `time wget webserver.containers` and observe how it's slow. It takes 25 to 45 seconds on my machine.

## Workarounds

The issue does not exist when
* either not using `AllowOverride All`
* or running the server on the host instead of inside a declarative container.

## Result of `nix-shell -p nix-info --run "nix-info -m"`:
```
- system: `"x86_64-linux"`
 - host os: `Linux 4.19.1, NixOS, 19.03pre158246.6141939d6e0 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(haslersn): `""`
 - channels(root): `"nixos-19.03pre158246.6141939d6e0, nixos-stable-18.09.1228.a4c4cbb613c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50854
