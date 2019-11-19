From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS4 server with Kerberos does not work
Date: Tue, 19 Nov 2019 16:44:51 +0000
Message-ID: <72722.c555597434@nixpkgs.nixlore.dev>
In-Reply-To: <72722@nixpkgs.nixlore.dev>
References: <72722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72722#issuecomment-555597434
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I studied manuals a bit and tried to reproduce your setup. This is as far as I got:
```nix
import <nixpkgs/nixos/tests/make-test.nix>

({pkgs, lib, ...}:

with lib;

let
  krb5 = 
    { enable = true;
      domain_realm."nfs.test"   = "NFS.TEST";
      libdefaults.default_realm = "NFS.TEST";
      realms."NFS.TEST" =
        { admin_server = "server.nfs.test";
          kdc = "server.nfs.test";
        };
    };

  hosts =
    ''
      192.168.1.1 client.nfs.test
      192.168.1.2 server.nfs.test
    '';

in

{
  name = "nfsv4-with-kerberos";
 
  nodes = {

    client = { lib, ... }:
      { inherit krb5;
        
        networking.extraHosts = hosts;

        fileSystems = lib.mkVMOverride
          { "/data" = {
              device  = "server.nfs.test:/";
              fsType  = "nfs";
              options = [ "nfsvers=4" "sec=krb5p" ];
            };
          };
      };

    server = { lib, ...}:
      { inherit krb5;

        networking.extraHosts = hosts;

        networking.firewall.enable = false;
        networking.firewall.allowedTCPPorts = [
          2049 # nfs
          88   # kerberos
          749  # kerberos admin
        ];

        services.kerberos_server.enable = true;
        services.kerberos_server.realms =
          { "NFS.TEST".acl = 
            [ 
              { access = "all"; principal = "nfs/server.nfs.test"; }
              { access = "all"; principal = "nfs/client.nfs.test"; }
              { access = "all"; principal = "admin/admin"; }
            ];
          };

        services.nfs.server.enable = true;
        services.nfs.server.createMountPoints = true;
        services.nfs.server.exports =
          ''
            /data client(rw,no_root_squash,fsid=0,sec=krb5p)
          '';
      };

  };

  testScript =
    ''
      # set up kerberos database
      $server->succeed("kdb5_util create -s -r NFS.TEST -P supersecretpassword");
      $server->succeed("systemctl restart kadmind.service kdc.service");
      $server->waitForUnit("kadmind.service");
      $server->waitForUnit("kdc.service");

      # add principals
      $server->succeed("kadmin.local add_principal -pw hunter2 nfs/server.nfs.test");
      $server->succeed("kadmin.local add_principal -pw hunter2 nfs/client.nfs.test");
      $server->succeed("kadmin.local add_principal -pw admin   admin/admin");

      # check on the nfs server
      $server->waitForUnit("nfs-server");
      $server->succeed("systemctl start network-online.target");
      $server->waitForUnit("network-online.target");

      # start client
      $client->succeed("systemctl start network-online.target");
      $client->waitForUnit("network-online.target");

      # test kerberos
      $client->succeed("echo hunter2 | kinit nfs/server.nfs.test");
      $client->succeed("echo hunter2 | kinit nfs/client.nfs.test");

      # test nfs mount
      $client->waitForUnit("data.mount");
    '';
})
```
Ticketing and unauthenticated NFS seems ok but I too can't get the nfs client to mount the export.
I'm sure I'm doing something wrong but with the good ol' unix style error reporting it's not easy to find out what.

The error (which doesn't make any sense to me) coming from mount.nfs is

    mount.nfs: an incorrect mount option was specified

and seems caused by passing `-o sec=krb5`, or any other method really.
