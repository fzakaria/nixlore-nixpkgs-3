From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't open files from gvfs mount
Date: Fri, 01 Feb 2019 13:57:17 +0000
Message-ID: <50254.c459730458@nixpkgs.nixlore.dev>
In-Reply-To: <50254@nixpkgs.nixlore.dev>
References: <50254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50254#issuecomment-459730458
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, can confirm the issue, will do more debugging.

```ShellSession
$ gio mount --list
Drive(0): VirtIO Disk
  Type: GProxyDrive (GProxyVolumeMonitorUDisks2)
Drive(1): Floppy Drive
  Type: GProxyDrive (GProxyVolumeMonitorUDisks2)
  Volume(0): Floppy Disk
    Type: GProxyVolume (GProxyVolumeMonitorUDisks2)
Drive(2): QEMU DVD-ROM
  Type: GProxyDrive (GProxyVolumeMonitorUDisks2)
Mount(0): jtojnar on localhost -> ftp://jtojnar@localhost/
  Type: GDaemonMount

$ mount | grep gvfs
gvfsd-fuse on /run/user/1000/gvfs type fuse.gvfsd-fuse (rw,nosuid,nodev,relatime,user_id=1000,group_id=100)

$ ps aux | grep gvfs
jtojnar   1011  0.0  0.3 408312  7352 ?        Ssl  13:48   0:00 /nix/store/siddx2x2qyq00fbx33hwjc85f5bmr46y-gvfs-1.38.1/libexec/gvfsd
jtojnar   1016  0.0  0.3 427784  7656 ?        Sl   13:48   0:00 /nix/store/siddx2x2qyq00fbx33hwjc85f5bmr46y-gvfs-1.38.1/libexec/gvfsd-fuse /run/user/1000/gvfs -f -o big_writes
jtojnar   1098  0.0  0.5 446224 10760 ?        Ssl  13:48   0:00 /nix/store/siddx2x2qyq00fbx33hwjc85f5bmr46y-gvfs-1.38.1/libexec/gvfs-udisks2-volume-monitor
jtojnar   1122  0.0  0.3 390272  6164 ?        Ssl  13:48   0:00 /nix/store/siddx2x2qyq00fbx33hwjc85f5bmr46y-gvfs-1.38.1/libexec/gvfs-mtp-volume-monitor
jtojnar   1126  0.0  0.2 388192  5424 ?        Ssl  13:48   0:00 /nix/store/siddx2x2qyq00fbx33hwjc85f5bmr46y-gvfs-1.38.1/libexec/gvfs-goa-volume-monitor
jtojnar   1130  0.0  0.3 403036  6432 ?        Ssl  13:48   0:00 /nix/store/siddx2x2qyq00fbx33hwjc85f5bmr46y-gvfs-1.38.1/libexec/gvfs-gphoto2-volume-monitor
jtojnar   1134  0.0  0.3 490948  7276 ?        Ssl  13:48   0:00 /nix/store/siddx2x2qyq00fbx33hwjc85f5bmr46y-gvfs-1.38.1/libexec/gvfs-afc-volume-monitor
jtojnar   1346  0.0  0.4 495808  9168 ?        Sl   13:48   0:00 /nix/store/siddx2x2qyq00fbx33hwjc85f5bmr46y-gvfs-1.38.1/libexec/gvfsd-trash --spawner :1.3 /org/gtk/gvfs/exec_spaw/0
jtojnar   1555  0.0  0.4 495932  9096 ?        Sl   13:49   0:00 /nix/store/siddx2x2qyq00fbx33hwjc85f5bmr46y-gvfs-1.38.1/libexec/gvfsd-network --spawner :1.3 /org/gtk/gvfs/exec_spaw/1
jtojnar   1573  0.0  0.6 683804 13244 ?        Sl   13:49   0:00 /nix/store/siddx2x2qyq00fbx33hwjc85f5bmr46y-gvfs-1.38.1/libexec/gvfsd-ftp --spawner :1.3 /org/gtk/gvfs/exec_spaw/3
jtojnar   1630  0.0  0.1 133432  2220 pts/1    S+   13:54   0:00 grep gvfs

$ ls -la /run/user/1000/gvfs
total 0
dr-x------  2 jtojnar users   0 Feb  1 13:48 .
drwx------ 11 jtojnar users 280 Feb  1 13:48 ..
```
