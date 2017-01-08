From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FUSE fs types don't work with systemd mount units
Date: Sun, 08 Jan 2017 08:01:13 +0000
Message-ID: <21748.c271136862@nixpkgs.nixlore.dev>
In-Reply-To: <21748@nixpkgs.nixlore.dev>
References: <21748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21748#issuecomment-271136862
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a small VM test along with a workaround which illustrates this:
```nix
import <nixpkgs/nixos/tests/make-test.nix> ({ pkgs, ... }: let
  snakeoil.private = pkgs.writeText "snakeoil.key" ''
    -----BEGIN OPENSSH PRIVATE KEY-----
    b3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW
    QyNTUxOQAAACDDynhanQHXZdPYJNddayJhnDAvFAyxNJ0HG9LyEniuVgAAAJjgHFG34BxR
    twAAAAtzc2gtZWQyNTUxOQAAACDDynhanQHXZdPYJNddayJhnDAvFAyxNJ0HG9LyEniuVg
    AAAEAO59AiwfCXXvFCY1Cayg4+H/ebglpf4wBu9URPKqu0DMPKeFqdAddl09gk111rImGc
    MC8UDLE0nQcb0vISeK5WAAAAD2FzemxpZ0BtbXJubWhybQECAwQFBg==
    -----END OPENSSH PRIVATE KEY-----
  '';

  snakeoil.public = pkgs.lib.concatStrings [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMPKeFqdAddl09gk111rImGcMC8UDLE0n"
    "Qcb0vISeK5W"
  ];

in {
  nodes = {
    server = {
      services.openssh.enable = true;
      users.users.root.openssh.authorizedKeys.keys = [ snakeoil.public ];
    };
    client = { pkgs, lib, ... }: {
      system.fsPackages = [ pkgs.sshfs-fuse ];
      nixpkgs.config.packageOverrides = super: {
        fuse = super.fuse.overrideDerivation (drv: {
          # Very hacky workaround to make sure that mount.fuse can search PATH:
          postPatch = (drv.postPatch or "") + ''
            sed -i \
              -e '/execl/i setenv("PATH", "/run/current-system/sw/bin", 1);' \
              util/mount.fuse.c
          '';
        });
      };

      systemd.services.inject-private-ssh-key = {
        wantedBy = [ "mnt.mount" ];
        before = [ "mnt.mount" ];
        after = [ "network-online.target" ];
        serviceConfig.Type = "oneshot";
        script = ''
          install -vD -m0600 "${snakeoil.private}" /root/.ssh/id_ed25519
          # Ensure that the host key of server is in known_hosts.
          ${pkgs.openssh}/bin/ssh -o StrictHostKeyChecking=no root@server true
        '';
      };

      systemd.mounts = lib.singleton {
        wantedBy = [ "multi-user.target" ];
        what = "root@server:/test";
        where = "/mnt";
        type = "fuse.sshfs";
      };
    };
  };

  testScript = ''
    $server->waitForUnit("sshd.service");
    $server->succeed("mkdir /test", "echo foo > /test/foo");
    $client->waitForUnit("multi-user.target");
    $client->succeed('cat /mnt/foo | grep -q "^foo$"');
  '';
})
```
