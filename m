From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS4 server with Kerberos does not work
Date: Fri, 22 Nov 2019 19:18:01 +0000
Message-ID: <72722.c557658883@nixpkgs.nixlore.dev>
In-Reply-To: <72722@nixpkgs.nixlore.dev>
References: <72722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72722#issuecomment-557658883
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't mind my last sentence: I realised you can copy it using kadmin. So, here's the updated version.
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

        services.xserver.xkbOptions = "ctrl:swapcaps";
        i18n.consoleUseXkbConfig    = true;

        networking.extraHosts = hosts;

        fileSystems = lib.mkVMOverride
          { "/data" = {
              device  = "server.nfs.test:/";
              fsType  = "nfs";
              options = [ "nfsvers=4" "sec=krb5p" "noauto" ];
            };
          };
      };

    server = { lib, ...}:
      { inherit krb5;

        services.xserver.xkbOptions = "ctrl:swapcaps";
        i18n.consoleUseXkbConfig    = true;

        networking.extraHosts = hosts;

        networking.firewall.allowedTCPPorts = [
          2049 # nfs
          88   # kerberos
          749  # kerberos admin
        ];

        services.kerberos_server.enable = true;
        services.kerberos_server.realms =
          { "NFS.TEST".acl =
            [ { access = "all"; principal = "admin/admin"; } ];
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

      # create principals
      $server->succeed("kadmin.local add_principal -randkey nfs/server.nfs.test");
      $server->succeed("kadmin.local add_principal -randkey nfs/client.nfs.test");
      $server->succeed("kadmin.local add_principal -pw admin admin/admin");

      # add principals to server keytab
      $server->succeed("kadmin.local ktadd nfs/server.nfs.test");
      $server->succeed("klist -k | grep nfs/server");

      # start client
      $client->succeed("systemctl start network-online.target");
      $client->waitForUnit("network-online.target");

      # add principals to server keytab
      $client->succeed("echo admin | kadmin -p admin/admin ktadd nfs/client.nfs.test");
      $client->succeed("klist -k | grep nfs/client");

      # test nfs mount
      $client->succeed("systemctl restart data.mount");
      $client->waitForUnit("data.mount");
    '';
})
```
There error is stil the same:

    client# [  103.697996] mount[748]: mount.nfs: an incorrect mount option was specified
