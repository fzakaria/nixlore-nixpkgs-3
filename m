From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: security.acme timeout because services.nginx takes time to start
Date: Thu, 05 Mar 2020 20:05:42 +0000
Message-ID: <81842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81842
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use [`services.nginx`](https://nixos.org/nixos/manual/options.html#opt-services.nginx.enable) with the option [`services.nginx.virtualHosts.<name>.enableACME`](https://nixos.org/nixos/manual/options.html#opt-services.nginx.virtualHosts._name_.enableACME) enabled. I also have a web server `systemd` service that specifies:
```
before = [
  "nginx.service"
]; 
```
Because my web server is a bit long to start, the `security.acme` timeout and its systemd unit fails.

**To Reproduce**
Use the following example module:
```nix
{ config, lib, pkgs, ... }:

with lib;

{
  options = {

    services.myserver = {

      enable = mkOption {
        type = types.bool;
        default = false;
        description = ''
          Whether to run MyServer.
        '';
      };

      FQDN = mkOption {
        type = types.str;
        example = "myserver.example.com";
        description = ''
          The Fully Qualified Domain Name of the MyServer application.
        '';
      };
    };
  };

  config =

  let

    cfg = config.services.myserver;

    httpPort = 8080;
  in

  mkIf cfg.enable {

    services.nginx = {
      enable = true;
      virtualHosts = {
        "${cfg.FQDN}" = {
          default = true;
          forceSSL = true;
          enableACME = true;
          acmeRoot = "/var/lib/acme/acme-challenges/${cfg.FQDN}";
          locations."/" = {
            proxyPass = "http://[::1]:${toString httpPort}";
          };
        };
      };
    };

    security.acme = {
      email = "me@example.com";
      acceptTerms = true;
    };

    networking.firewall.allowedTCPPorts = [ 80 443 ];

    systemd.services.myserver = {

      description = "MyServer Web App";

      wantedBy = [
        "multi-user.target"
        "nginx.service"
      ];
      before = [
        "nginx.service"
      ];

      preStart = ''
        echo "Delay the start…"
        sleep 30
        echo "…done!"
      '';

      script = ''
        echo "Hello world!"
      '';
    };
  };
}

```
**Expected behavior**
The acme systemd units created by [`services.nginx`](https://github.com/NixOS/nixpkgs/blob/2467f13f7ba0cee19557e1fe3a3e76fb76078637/nixos/modules/services/web-servers/nginx/default.nix#L682) should wait that nginx is started before starting.

**Metadata**
```
# nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/5h35s50503spks8gkxdv3kk4szz8vx9g-bash-interactive-4.4-p23-dev
copying path '/nix/store/5h35s50503spks8gkxdv3kk4szz8vx9g-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.22, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: nixos/modules/services/web-servers/nginx
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81842
