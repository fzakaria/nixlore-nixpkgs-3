From: "gunar" <gunar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nofail option breaks remounting changed filesystems
Date: Thu, 27 Jul 2023 20:12:50 +0000
Message-ID: <31260.c1654495112@nixpkgs.nixlore.dev>
In-Reply-To: <31260@nixpkgs.nixlore.dev>
References: <31260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31260#issuecomment-1654495112
X-GitHub-Login: gunar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the `nofail` option isn't observed at all. The machine fails to boot up if I remove the USB SSD.

This is my workaround:

```nix
  # XXX: This isn't working
  # fileSystems."/backup" = {
  #   device = "/dev/mapper/ssd";
  #   options = [ "nofail" ];
  # };
 systemd.services.myBackupMount = {
    description = "Mount /backup";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = "yes";
      ExecStart = "${pkgs.utillinux}/bin/mount /dev/mapper/ssd /backup";
      ExecStop = "${pkgs.utillinux}/bin/umount /backup";
    };
    unitConfig = {
      ConditionPathExists = "/dev/mapper/ssd";
    };
  };
```
