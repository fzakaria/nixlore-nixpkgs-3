From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers (port to 16.09)
Date: Fri, 14 Oct 2016 11:59:38 +0000
Message-ID: <19523.c253781087@nixpkgs.nixlore.dev>
In-Reply-To: <19523@nixpkgs.nixlore.dev>
References: <19523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19523#issuecomment-253781087
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I've checked this patch on top of https://github.com/NixOS/nixpkgs/commit/6751f9464f6793cd4540129009ec266f3916d47d

`enableTun = true;` is crucial for the following NixOps configuration to work:

```
{

  vbox = { config, pkgs, lib, nodes, ...}: {
    deployment.targetEnv = "virtualbox";
    deployment.virtualbox.headless = true;

    environment.systemPackages = [
      pkgs.traceroute
      pkgs.telnet
    ];

    containers.c-analy = {
      autoStart = true;
      bindMounts."/var/lib/containers".hostPath = "/var/lib/containers";
      privateNetwork = true;
      hostAddress = "192.168.33.1";
      localAddress = "192.168.33.2";
      enableTun = true;
      config = {
        environment.systemPackages = [
          pkgs.traceroute
          pkgs.telnet
        ];
        networking.extraHosts = ''
          192.168.56.101 vbox vbox-unencrypted
          192.168.56.102 vboxServer vboxServer-unencrypted
        '';

        services.openvpn.servers.client.autoStart = false;
        services.openvpn.servers.client.config = ''
            remote vboxServer 1194
            dev tun
            proto tcp-client
            ifconfig 10.8.0.2 10.8.0.1
            secret /root/static.key
            verb 10
        '';
        services.postgresql.enable = true;
      };
    };

    networking.nat.enable = true;
    networking.nat.internalInterfaces = ["ve-+"];
    networking.nat.externalInterface = "enp0s8";

    system.stateVersion = "16.09";
  };

  vboxServer = { config, pkgs, lib, nodes, ...}: {
    deployment.targetEnv = "virtualbox";
    deployment.virtualbox.headless = true;

    environment.systemPackages = [
      pkgs.traceroute
      pkgs.telnet
    ];

    services.openvpn = {
      servers.main.autoStart = false;
      servers.main.config = ''
        dev tun
        proto tcp-server
        ifconfig 10.8.0.1 10.8.0.2
        secret /root/static.key
        port 1194
      '';
    };
    networking.firewall.allowedTCPPorts = [ 1194 ];
    system.stateVersion = "16.09";
  };

}
```
