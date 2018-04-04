From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dhcpd4/dhcpd6
Date: Wed, 04 Apr 2018 10:48:53 +0000
Message-ID: <38424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38424
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Issue description

sometimes in the log i see **Can't create new lease file: Permission denied** and then i think that dhcpd does not work correctly anymore until i restart it using:

    systemctl restart dhcpd4

or

    systemctl restart dhcpd6

(both ipv4 and ipv6 is affected)
```
-- Logs begin at Wed 2018-04-04 09:59:55 CEST, end at Wed 2018-04-04 12:37:30 CEST. --
Apr 04 12:07:23 status.nixcloud.io dhcpd6[27452]: Solicit message from fe80::9c98:a8ff:fece:bad2 port 546, transaction ID 0x6169C800
Apr 04 12:07:23 status.nixcloud.io dhcpd6[27452]: Picking pool address 2a01:4f8:221:3744:5ca1:4825:69b4:37de
Apr 04 12:07:23 status.nixcloud.io dhcpd6[27452]: Advertise NA: address 2a01:4f8:221:3744:5ca1:4825:69b4:37de to client with duid 00:01:00:01:22:57:60:5a:9e:98:a8:ce:ba:d2 iaid = 1 valid for 86400 seconds
Apr 04 12:07:23 status.nixcloud.io dhcpd6[27452]: Sending Advertise to fe80::9c98:a8ff:fece:bad2 port 546
Apr 04 12:07:23 status.nixcloud.io dhcpd6[27452]: Request message from fe80::9c98:a8ff:fece:bad2 port 546, transaction ID 0xD4A8F700
Apr 04 12:07:23 status.nixcloud.io dhcpd6[27452]: Reply NA: address 2a01:4f8:221:3744:5ca1:4825:69b4:37de to client with duid 00:01:00:01:22:57:60:5a:9e:98:a8:ce:ba:d2 iaid = 1 valid for 86400 seconds
Apr 04 12:07:23 status.nixcloud.io dhcpd6[27452]: Can't create new lease file: Permission denied
Apr 04 12:07:23 status.nixcloud.io dhcpd6[27452]: Sending Reply to fe80::9c98:a8ff:fece:bad2 port 546
Apr 04 12:08:50 status.nixcloud.io dhcpd6[27452]: Confirm message from fe80::9c98:a8ff:fece:bad2 port 546, transaction ID 0x7D377B00
Apr 04 12:08:50 status.nixcloud.io dhcpd6[27452]: Sending Reply to fe80::9c98:a8ff:fece:bad2 port 546
Apr 04 12:11:12 status.nixcloud.io dhcpd6[27452]: Release message from fe80::9c98:a8ff:fece:bad2 port 546, transaction ID 0x3DBEDB00
Apr 04 12:11:12 status.nixcloud.io dhcpd6[27452]: Client 00:01:00:01:22:57:60:5a:9e:98:a8:ce:ba:d2 releases address 2a01:4f8:221:3744:5ca1:4825:69b4:37de
Apr 04 12:11:12 status.nixcloud.io dhcpd6[27452]: Sending Reply to fe80::9c98:a8ff:fece:bad2 port 546
```
## dhcp-4.3.4 -> server/db.c

nix-shell '<nixpkgs>' -A dhcp
unpackPhase

and then see the file `server/db.c`:
```
        int db_fd;
        int db_validity;
        FILE *new_db_file;
                
        /* Make a temporary lease file... */
        time(&t);

        db_validity = lease_file_is_corrupt;
                
        /* %Audit% Truncated filename causes panic. %2004.06.17,Safe%
         * This should never happen since the path is a configuration
         * variable from build-time or command-line.  But if it should,
         * either by malice or ignorance, we panic, since the potential
         * for havoc is high.
         */
        if (snprintf (newfname, sizeof newfname, "%s.%d",
                     path_dhcpd_db, (int)t) >= sizeof newfname)
                log_fatal("new_lease_file: lease file path too long");
                 
        db_fd = open (newfname, O_WRONLY | O_TRUNC | O_CREAT, 0664);
        if (db_fd < 0) {
                log_error ("Can't create new lease file: %m");
                return 0;
        }
```
## systemctl cat dhcpd4
```
systemctl cat dhcpd4
# /nix/store/7xa3v7jzdsvyi4mmbizbljasq2y538kl-unit-dhcpd4.service/dhcpd4.service
[Unit]
After=network.target
Description=DHCPv4 server

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/vg0s4sl74f5ik64wrrx0q9n6m48vvmgs-glibc-locales-2.26-131/lib/locale/locale-archive"
Environment="PATH=/nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin:/nix/store/364b5gkvgrm87bh1scxm5h8shp975n0r-findutils-4.6.0/bin:/nix/store/s63b2myh6rxfl4aqwi9yxd6rq66djk33-gnugrep-3.1/bin:/nix/store/navldm477k3ar6cy0zlw>
Environment="TZDIR=/nix/store/brib029xs79az5vhjd5nhixp1l39ni31-tzdata-2017c/share/zoneinfo"



ExecStart='@/nix/store/3v1nsbwm8hn3x9q63xry9wdh8f6rlrcd-dhcp-4.3.4/sbin/dhcpd' 'dhcpd4' '-4' '-pf' '/run/dhcpd4/dhcpd.pid' '-cf' '/nix/store/62jmls3csjxj9klwnkfiarq0bpf8fdqr-dhcpd.conf' '-lf' '/var/lib/dhcp/dhcpd.leases' '-user' 'dhcpd'>
ExecStartPre=/nix/store/zinflyx2g1m8slz8in7qv8f60b13z1gj-unit-script/bin/dhcpd4-pre-start
PIDFile=/run/dhcpd4/dhcpd.pid
Restart=always
RuntimeDirectory=dhcpd4
Type=forking

```
## dhcpd4-pre-start
```
cat /nix/store/zinflyx2g1m8slz8in7qv8f60b13z1gj-unit-script/bin/dhcpd4-pre-start
#! /nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -e
mkdir -m 755 -p /var/lib/dhcp
touch /var/lib/dhcp/dhcpd.leases
```
# solution/fix

we should probably fix it this way:
```
diff --git a/nixos/modules/services/networking/dhcpd.nix b/nixos/modules/services/networking/dhcpd.nix                                                                                                                                       
index 2eac6dfec5b..fd7e317eee9 100644                                                                                                                                                                                                        
--- a/nixos/modules/services/networking/dhcpd.nix                                                                                                                                                                                            
+++ b/nixos/modules/services/networking/dhcpd.nix                                                                                                                                                                                            
@@ -36,6 +36,7 @@ let                                                                                                                                                                                                                        
                                                                                                                                                                                                                                             
       preStart = ''                                                                                                                                                                                                                         
         mkdir -m 755 -p ${cfg.stateDir}                                                                                                                                                                                                     
+        chown dhcpd:nogroup ${cfg.stateDir}                                                                                                                                                                                                 
         touch ${cfg.stateDir}/dhcpd.leases                                                                                                                                                                                                  
       '';  
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38424
