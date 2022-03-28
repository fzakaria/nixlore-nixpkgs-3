From: "ZoomRmc" <ZoomRmc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Mon, 28 Mar 2022 09:25:31 +0000
Message-ID: <72970.c1080406538@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1080406538
X-GitHub-Login: ZoomRmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem still persists, although, I'm not sure the reasons are still the same - currently, NixOS can't generate a fsck service name.
I need to be using persistent block device names, as I have multiple controllers and short labels change randomly on boot.

```
[   20.178828] systemd-fstab-generator[492]: Failed to create fsck service name: File name too long
[   21.176951] systemd[488]: /nix/store/kxqqbyxf4w0bg4n2ip1qq3kr5bw4hdq0-systemd-249.7/lib/systemd/system-generators/systemd-fstab-generator failed with exit status 1.
```

The config is:
```nix
    "/data" = {
      device = "/dev/disk/by-id/wwn-0x50014ee2671c3970:/dev/disk/by-id/wwn-0x50014ee657c4ef16-part1:/dev/disk/by-id/wwn-0x50014ee657dcf49d-part3:/dev/disk/by-id/wwn-0x5000cca369ce34a9:/dev/disk/by-id/wwn-0x5000039ffef41ed1";
      fsType = "bcachefs";
      options = [ "verbose" "nofail" "noatime" "x-systemd.device-timeout=25s" ];
    };
```

Do I need to file a separate issue?
