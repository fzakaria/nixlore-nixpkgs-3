From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.network brdige problems
Date: Sat, 16 Feb 2019 12:27:09 +0000
Message-ID: <55687.c464342923@nixpkgs.nixlore.dev>
In-Reply-To: <55687@nixpkgs.nixlore.dev>
References: <55687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55687#issuecomment-464342923
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I found now a solution.

Problem was the dhcp part in the networking section. The dhcp made all "natural" interfaces become active so that didn't play with the systemd.network bridge setup.

Furthermore, I needed dhcp in the initrd and zfs needs the hostid. For those those reasons I couldn't get rid of the whole networking section and that's why I used dhcp in there.

My solution is now:

```
# Add network support to initrd - needed for remote unlocking encrypted zfs root drive
boot.kernelParams = [ "ip=dhcp" ];

# Setup Network Bridge using systemd.network
    systemd.network = {
        enable = true;
        netdevs.br0.netdevConfig = {
            Name = "br0";
            Kind = "bridge";
        };
        networks = {
            eth0 = {
                matchConfig = { Name = "eth0"; };
                networkConfig = { Bridge = "br0"; };
                DHCP = "no";   # Not sure if this is needed but since DHCP interfered before better to be explicit
            };
            br0 = {
                matchConfig = { Name = "br0"; };
                networkConfig = { DHCP = "yes"; };
                dns = [ "127.0.0.1" "10.10.10.1" "8.8.8.8" "8.8.4.4" ];  # DNS was earlier done by networking but not anymore. So I need it here
            };
        };
    };

    # Setup networking
    networking = {
        usePredictableInterfaceNames = true;
        hostName = "${mySecrets.hostname}"; # Define your hostname.
        hostId = "10101003";
        #  enable = true;  # Enables wireless. Disable when using network manager
        useDHCP = false;    # We do not want to bring up network interfaces here - that's the job of systemd.network
        nameservers = [ "127.0.0.1" "10.10.10.1" "8.8.8.8" "8.8.4.4" ];
        firewall = {
            enable = false;
            allowPing = true;
            allowedUDPPorts = [ 5000 5001 ];
            allowedTCPPorts = [ 22 5000 5001 ];
            # Netcat: 5000
            # IPerf: 5001
        };
        enableIPv6 = false;
    };
