From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mount option x-systemd.makefs fails due to hardcoded path
Date: Fri, 21 Apr 2023 21:22:29 +0000
Message-ID: <41180.c1518347200@nixpkgs.nixlore.dev>
In-Reply-To: <41180@nixpkgs.nixlore.dev>
References: <41180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41180#issuecomment-1518347200
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
import <nixpkgs/nixos/tests/make-test-python.nix> ({ lib, pkgs, ... }: {
  name = "foo";

  nodes.machine = { pkgs, ... }: {
    virtualisation.emptyDiskImages = [ 512 ];
    virtualisation.fileSystems."/foo" = {
      device = "/dev/vdb";
      fsType = "ext4";
      options = ["x-systemd.makefs"];
    };
  };

  testScript = ''
    machine.wait_for_unit("multi-user.target")
    print(machine.succeed("cat /etc/fstab"))
    machine.succeed("mount | grep '/dev/vdb on /foo'")
  '';
})
```
```
machine # [    2.182599] systemd[1]: Starting Make File System on /dev/vdb...
machine # [    2.190177] systemd-makefs[523]: mkfs binary for ext4 is not available.
```
