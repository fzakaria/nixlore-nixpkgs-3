From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS4 server with Kerberos does not work
Date: Sun, 17 Nov 2019 15:28:43 +0000
Message-ID: <72722.c554756693@nixpkgs.nixlore.dev>
In-Reply-To: <72722@nixpkgs.nixlore.dev>
References: <72722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72722#issuecomment-554756693
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply!

both machines have:
```
    networking.hosts."127.0.1.1" = [ "${config.networking.hostName}.lan" ];

    krb5 = {
        enable = true;
        domain_realm.".lan" = "LAN";
        libdefaults.default_realm = "LAN";
        realms."LAN" = {
            admin_server = "bluebox.lan";
            kdc = "bluebox.lan";
        };
    };
```

bluebox (the server):
```
    networking = {
        hostName = "bluebox";
        firewall = {
            enable = true;
            allowedTCPPorts = [
                                2049 # nfs
                                88 # kerberos
                                749 # kerberos admin
                              ];
      };
    };
    services = {
        kerberos_server = {
            enable = true;
            realms."LAN" = {};
        };
        nfs.server = {
            enable = true;
            exports = ''
                /mnt bluescreen.lan(rw,no_root_squash,crossmnt,sec=krb5) 
            '';
        };
    };
```

bluescreen (the client):
```
    fileSystems."/bluebox" = {
        device = "bluebox.lan:/mnt";
        fsType = "nfs";
        options = [ "x-systemd.automount" "noauto" "nfsvers=4.2" "sec=krb5"];
    };
```

Other setup (which is manual / imperative) is kerberos itself. Described [here](https://serverfault.com/questions/989749/how-should-i-proceed-debugging-nfs4kerberos) 

Everything works fine if I remove `sec=krb5`, so it's clear the issue lies in there.
Client side seems fine as well, because the same thing (including sec=krb5) works when I point the filesystem to a debian-based machine. So it must be something on the nfsd (server) side on NixOS.
