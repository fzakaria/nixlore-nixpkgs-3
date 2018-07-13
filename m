From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocserv: init at 0.12.1
Date: Fri, 13 Jul 2018 18:07:52 +0000
Message-ID: <42871.c404910504@nixpkgs.nixlore.dev>
In-Reply-To: <42871@nixpkgs.nixlore.dev>
References: <42871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42871#issuecomment-404910504
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it works as expected, with me typing this to you connected to ocserv.
This is what my final config looked like, for anyone that needs it:
```
        # ocserv users
        users.extraUsers.my-name.hashedPassword = "insert legit sha-512 password here";
        
        # ocserv ACME
        services.nginx = {
            enable = true;
            virtualHosts."my-server" = {
                enableACME = true;
            };
        };
        
        # ocserv Firewall
        networking.firewall = {
            allowedTCPPorts = [ 8443 ];
            allowedUDPPorts = [ 8443 ];
        };
        networking.nat = {
            enable = true;
            externalInterface = "enp2s0";
            internalIPs = [ "192.168.1.0/24" ];
        };
        
        # IP forwarding and congestion control
        boot.kernel.sysctl = {
            "net.ipv4.ip_forward" = true;
            "net.ipv6.conf.all.forwarding" = true;
            "net.core.default_qdisc" = "fq";
            "net.ipv4.tcp_congestion_control" = "bbr";
        };
        
        # OpenConnect Server
        services.ocserv = {
            enable = true;
            config = ''
                auth = "pam[gid-min=1000]"
                tcp-port = 8443
                udp-port = 8443
                run-as-user = nobody
                run-as-group = nogroup
                socket-file = /var/run/ocserv-socket
                server-cert = ${config.security.acme.directory}/my-server/fullchain.pem
                server-key = ${config.security.acme.directory}/my-server/key.pem
                isolate-workers = true
                keepalive = 32400
                dpd = 90
                mobile-dpd = 1800
                switch-to-tcp-timeout = 25
                try-mtu-discovery = true
                cert-user-oid = 0.9.2342.19200300.100.1.1
                tls-priorities = "NORMAL:%SERVER_PRECEDENCE:%COMPAT:-VERS-SSL3.0"
                auth-timeout = 240
                min-reauth-time = 5
                max-ban-score = 80
                ban-reset-time = 1200
                cookie-timeout = 300
                deny-roaming = false
                rekey-time = 172800
                rekey-method = ssl
                use-utmp = true
                use-occtl = true
                pid-file = /var/run/ocserv.pid
                device = vpns
                predictable-ips = true
                default-domain = my-server
                ipv4-network = 192.168.1.0/24
                ipv4-netmask = 255.255.255.0
                ipv6-network = fda9:4efe:7e3b:03ea::/48
                ipv6-subnet-prefix = 64
                tunnel-all-dns = true
                dns = 1.1.1.1
                compression = true
                ping-leases = false
            '';
        };
```
