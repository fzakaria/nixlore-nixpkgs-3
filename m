From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Swap error
Date: Tue, 18 Nov 2014 15:08:24 +0000
Message-ID: <5037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5037
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I have

```
 swapDevices =
   [ { device = "/dev/md126p2"; }
   ];
```

But last updates i'm getting

```
A dependency job for swap.target failed. See 'journalctl -xn' for details.
warning: the following units failed: dev-disk-byx2did-mdx2duuidx2d503ce7ae:e0e0c113:0fbd5ce4:232cb0e3x2dpart2.swap, dev-disk-byx2duuid-650f9b63x2d68e4x2d45fcx2d97c7x2d00e73ec5470d.swap

● dev-disk-byx2did-mdx2duuidx2d503ce7ae:e0e0c113:0fbd5ce4:232cb0e3x2dpart2.swap - /dev/disk/byx2did/mdx2duuidx2d503ce7ae:e0e0c113:0fbd5ce4:232cb0e3x2dpart2
   Loaded: loaded
   Active: failed (Result: exit-code) since Tue 2014-11-18 18:05:52 MSK; 12ms ago
     What: /dev/disk/byx2did/mdx2duuidx2d503ce7ae:e0e0c113:0fbd5ce4:232cb0e3x2dpart2
  Process: 27814 ExecActivate=/nix/store/ash6ha16a2rb2jyasxc8ljjjhp3iancv-util-linux-2.25.1/sbin/swapon /dev/disk/byx2did/mdx2duuidx2d503ce7ae:e0e0c113:0fbd5ce4:232cb0e3x2dpart2 (code=exited, status=255)

Nov 18 18:05:52 nixos swapon[27814]: swapon: stat failed /dev/disk/byx2did/mdx2duuidx2d503ce7ae:e0e0c113:0fbd5ce4:232cb0e3x2dpart2: No such file or directory
Nov 18 18:05:52 nixos systemd[1]: dev-disk-byx2did-mdx2duuidx2d503ce7ae:e0e0c113:0fbd5ce4:232cb0e3x2dpart2.swap swap process exited, code=exited status=255
Nov 18 18:05:52 nixos systemd[1]: Failed to activate swap /dev/disk/byx2did/mdx2duuidx2d503ce7ae:e0e0c113:0fbd5ce4:232cb0e3x2dpart2.
Nov 18 18:05:52 nixos systemd[1]: Unit dev-disk-byx2did-mdx2duuidx2d503ce7ae:e0e0c113:0fbd5ce4:232cb0e3x2dpart2.swap entered failed state.

● dev-disk-byx2duuid-650f9b63x2d68e4x2d45fcx2d97c7x2d00e73ec5470d.swap - /dev/disk/byx2duuid/650f9b63x2d68e4x2d45fcx2d97c7x2d00e73ec5470d
   Loaded: loaded
   Active: failed (Result: exit-code) since Tue 2014-11-18 18:05:52 MSK; 317ms ago
     What: /dev/disk/byx2duuid/650f9b63x2d68e4x2d45fcx2d97c7x2d00e73ec5470d
  Process: 27813 ExecActivate=/nix/store/ash6ha16a2rb2jyasxc8ljjjhp3iancv-util-linux-2.25.1/sbin/swapon /dev/disk/byx2duuid/650f9b63x2d68e4x2d45fcx2d97c7x2d00e73ec5470d (code=exited, status=255)

Nov 18 18:05:52 nixos systemd[1]: dev-disk-byx2duuid-650f9b63x2d68e4x2d45fcx2d97c7x2d00e73ec5470d.swap swap process exited, code=exited status=255
Nov 18 18:05:52 nixos systemd[1]: Failed to activate swap /dev/disk/byx2duuid/650f9b63x2d68e4x2d45fcx2d97c7x2d00e73ec5470d.
Nov 18 18:05:52 nixos systemd[1]: Unit dev-disk-byx2duuid-650f9b63x2d68e4x2d45fcx2d97c7x2d00e73ec5470d.swap entered failed state.
Nov 18 18:05:52 nixos swapon[27813]: swapon: stat failed /dev/disk/byx2duuid/650f9b63x2d68e4x2d45fcx2d97c7x2d00e73ec5470d: No such file or directory
warning: error(s) occured while switching to the new configuration
```

But my swap is running and system is updated. What's that?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5037
