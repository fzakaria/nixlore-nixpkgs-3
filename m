From: "netvl" <netvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Tue, 02 Feb 2021 09:21:11 +0000
Message-ID: <69414.c771492804@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-771492804
X-GitHub-Login: netvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer! Actually, yesterday I was able to make it work. It failed with really weird errors for me, until I realized that I need some more firewall config for DHCP to work within the container, and for connections to go through to the services launched inside it. I need to polish it a bit and add some automatic firewall setup, but something along the following lines works:
```
{ pkgs, ... }:

{
  ...
  environment.etc = {
    "systemd/network/80-container-vz.network" = {
      source = "${pkgs.systemd}/lib/systemd/network/80-container-vz.network";
    };
  };

  containers = {
    example = {
      autoStart = true;
      ephemeral = true;
      privateNetwork = true;

      forwardPorts = [
        {
          containerPort = 80;
          hostPort = 1280;
          protocol = "tcp";
        }
        {
          containerPort = 443;
          hostPort = 12443;
          protocol = "tcp";
        }
      ];

      extraFlags = [
        "--network-zone=example"
      ];

      bindMounts = {
        "/var/lib/caddy" = {
          hostPath = "/var/lib/example/caddy";
          isReadOnly = false;
        };
      };

      config = { ... }: {
        networking = {
          useHostResolvConf = false;
          useNetworkd = true;

          firewall.allowedTCPPorts = [
            80 443
          ];
        };

        services.caddy = {
          enable = true;
          email = "johndoe@example.com";
          config = ''
            :443

            respond "Hello world!"
          '';
        };

        # Link virtual host link configuration unit
        environment.etc = {
          "systemd/network/80-container-host0.network" = {
            source = "${pkgs.systemd}/lib/systemd/network/80-container-host0.network";
          };
        };
      };
    };
  };
}
```
A rule like this is necessary for DHCP requests to go through from the container's networkd to the host's networkd:
```
> sudo iptables -I INPUT 1 -i vz-example -j ACCEPT
```
(at least, I think I added it for this reason yesterday >_<)

Then some more setup is necessary for port forwarding to work with the restrictive DROP policy on the FORWARD chain. I'm still figuring it out, but it is not related with using networkd in the container.

Regarding your example - I'm not quite sure I understand how it works. Isn't the `/var/lib/machines/<name>` subdirectory supposed to contain an image of the container? I see there is a script which does some kind of setup there, but it only creates some empty directories and a couple of empty files, and that's it. If I wanted to use a systemd-based setup inside the container, with some services and such, will this be enough?
