From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers (port to 16.09)
Date: Mon, 07 Nov 2016 18:13:33 +0000
Message-ID: <19523.c258915578@nixpkgs.nixlore.dev>
In-Reply-To: <19523@nixpkgs.nixlore.dev>
References: <19523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19523#issuecomment-258915578
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kampfschlaefer I agree with you, that there should be more tests. I've adapted the above nixops deployment as NixOS test

Please, test as following:
```
# set up a basic VPN between server and container in client and ping container from server
$ NIX_PATH=nixpkgs=https://nixos.org/channels/nixos-16.03/nixexprs.tar.xz nix-build proof.nix   # WORKS
$ NIX_PATH=nixpkgs=https://nixos.org/channels/nixos-16.09/nixexprs.tar.xz nix-build proof.nix   # doesn't work 
$ NIX_PATH=nixpkgs=https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz nix-build proof.nix   # doesn't work 
```
This proves the regression. In similar manner it is easy to show, that adding `nodes.client.containers.c-analy.enableTun = true;` will fix the test for `nixos-unstable`.

The `proof.nix` file
```
import <nixpkgs/nixos/tests/make-test.nix> ({ pkgs, ...} :

let key = pkgs.runCommand "static.key" {} ''
  ${pkgs.openvpn}/bin/openvpn --genkey --secret $out
'';
in {
  name = "vpn-in-container";

  nodes.server = { config, pkgs, lib, nodes, ...}: {
    virtualisation.vlans = [ 1 ];
    networking.firewall.allowedTCPPorts = [ 1194 ];
    environment.etc.deploy-key.source = key;
    services.openvpn.servers.main = {
      autoStart = false;
      config = ''
        dev tun
        proto tcp-server
        ifconfig 10.8.0.1 10.8.0.2
        secret /root/static.key
        port 1194
      '';
    };
   };

  nodes.client = { config, pkgs, lib, nodes, ...}: {
    virtualisation.vlans = [ 1 ];
    networking.nat.enable = true;
    networking.nat.internalInterfaces = ["ve-+"];
    networking.nat.externalInterface = "eth1";
    environment.etc.deploy-key.source = key;

    containers.c-analy = {
      autoStart = true;
      privateNetwork = true;
      hostAddress = "192.168.33.1";
      localAddress = "192.168.33.2";
      config = {
        networking.extraHosts = ''
          ${(pkgs.lib.head nodes.server.config.networking.interfaces.eth1.ip4).address} vpn-server
        '';

        services.openvpn.servers.client.autoStart = false;
        services.openvpn.servers.client.config = ''
            remote vpn-server 1194
            dev tun
            proto tcp-client
            ifconfig 10.8.0.2 10.8.0.1
            secret ${key}
        '';
      };
    };
  };

  testScript =
   let clientKeyPath = "/var/lib/containers/c-analy/root/static.key"; in
      ''
        #startAll;
        $server->start;
        $client->start;
        $server->sleep(10);
        $server->succeed("cat /etc/deploy-key > /root/static.key && chown root:root /root/static.key && chmod 600 /root/static.key");
        $server->succeed("systemctl start openvpn-main.service &");
        $server->waitUntilSucceeds("ping -c 1 10.8.0.1");

        $client->succeed("cat /etc/deploy-key > ${clientKeyPath} && chown root:root ${clientKeyPath} && chmod 600 ${clientKeyPath}");
        $client->succeed("systemctl start openvpn-client.service -M c-analy &");
        $client->waitUntilSucceeds("nixos-container run c-analy -- ping -c 1 vpn-server");

        $server->succeed("ping -c 1 10.8.0.2");
      '';
  })
```
