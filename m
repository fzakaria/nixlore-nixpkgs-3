From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dev-vboxnetctl.device fails
Date: Mon, 28 Apr 2014 15:37:15 +0000
Message-ID: <2436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2436
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With systemd-212:

```
$ stat /dev/vboxnetctl 
  File: ‘/dev/vboxnetctl’
  Size: 0               Blocks: 0          IO Block: 4096   character special file
Device: 4h/4d   Inode: 1629        Links: 1     Device type: a,3a
Access: (0600/crw-------)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2014-04-28 11:09:52.804999941 -0400
Modify: 2014-04-28 11:09:52.804999941 -0400
Change: 2014-04-28 11:09:52.804999941 -0400
 Birth: -
```

```
$ systemctl status dev-vboxnetctl.device
● dev-vboxnetctl.device
   Loaded: loaded
   Active: inactive (dead)

Apr 28 11:11:22 nixos systemd[1]: Job dev-vboxnetctl.device/start timed out.
Apr 28 11:11:22 nixos systemd[1]: Timed out waiting for device dev-vboxnetctl.device.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2436
