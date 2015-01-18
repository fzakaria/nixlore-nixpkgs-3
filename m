From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service doesn't start on reboot
Date: Sun, 18 Jan 2015 21:54:45 +0000
Message-ID: <5832.c70428066@nixpkgs.nixlore.dev>
In-Reply-To: <5832@nixpkgs.nixlore.dev>
References: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-70428066
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also got NixOS 14.12.

My config is probably special as I'm setting the IPv6 address and the IPv6 GW manually, as follows

#### main config

```
[root@www:~]# cat /etc/nixos/configuration.nix 
...
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./nginx-config.nix
      ./postfix-config.nix
    ];
...
  networking = {
    hostName = "www";
    domain = "####";
    hostId = "####";

    firewall.allowedTCPPorts = [ 25 80 443 587 ];
    firewall.allowPing = true;

    #
    # manually setup IPv6
    # IPv6 address: ####:####:#:###::####/64
    # IPv6 gateway: ####:####:#::1
    #
    localCommands = 
    ''
    ip -6 addr add ####:####:#:###::####/64 dev eth0
    ip -6 route add ####:####:#::1 dev eth0
    ip -6 route add default via ####:####:#::1 dev eth0
    '';
  };
```

#### nginx config

```
[root@www:~]# cat /etc/nixos/nginx-config.nix
{ config, pkgs, ... }:

{
  services.nginx.enable = true;

  services.phpfpm.poolConfigs = {
...
  };

  #services.nginx.config = pkgs.lib.readFile /etc/nginx.conf;
  services.nginx.config =
''
pid /var/run/nginx.pid;

worker_processes 1;

events {
        worker_connections 512;
        multi_accept on;
        use epoll;
}

http {
        include ${pkgs.nginx}/conf/mime.types;
        default_type application/octet-stream;
...
        ##
        # by default return 444 (== The connection was reset)
        ##
        server {
            listen ##.##.###.###:80 default;
            listen [####:####:#:###::####]:80 default;
            return 444;
        }

        server {
            listen ##.##.###.###:443 ssl default;
            listen [####:####:#:###::####]:443 ssl default;
            return 444;
        }
...

}
```
