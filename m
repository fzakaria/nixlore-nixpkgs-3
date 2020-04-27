From: "jkryl" <jkryl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LXD should have more tools in its path
Date: Mon, 27 Apr 2020 11:59:22 +0000
Message-ID: <31117.c619937742@nixpkgs.nixlore.dev>
In-Reply-To: <31117@nixpkgs.nixlore.dev>
References: <31117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31117#issuecomment-619937742
X-GitHub-Login: jkryl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this problem with lvm storage backend and was able to work around it by putting the following line to /etc/nixos/configuration.nix:

```
  systemd.services.lxd.path = with pkgs; [ lvm2 thin-provisioning-tools ];
```

The line above includes lvm tools in the PATH of lxd daemon. Until I did that I was getting the following error from `lxd init` or `lxc` when trying to create a storage pool:
```
$ lxc storage create lxd lvm source=/dev/sdb1
Error: Error getting LVM version: Failed to run: lvm version:
output:''
```
