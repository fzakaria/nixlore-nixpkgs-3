From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Regression_in_autofs:_cannot_open_mount_module_nfs_(/nix/st?= =?utf-8?q?ore/=E2=80=A6-autofs-5.1.3/lib/autofs/mount=5Fnfs.so:_undefined?= =?utf-8?q?_symbol:_xdr=5Fexports)?=
Date: Tue, 03 Oct 2017 15:52:39 +0000
Message-ID: <28282.c333886547@nixpkgs.nixlore.dev>
In-Reply-To: <28282@nixpkgs.nixlore.dev>
References: <28282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28282#issuecomment-333886547
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that 17.09 is out and I've upgraded to it, this issue reproduces for hosts mount too. With this in auto.master:

```
/net      -hosts -nolock --timeout=60
```

I get this in logs:
```
Oct 03 18:31:47 hn automount[966]: failed to to open config /etc/autofs.conf
Oct 03 18:31:47 hn automount[966]: failed to to open old config /autofs
Oct 03 18:31:47 hn automount[972]: Starting automounter version 5.1.3, master map /nix/store/z1s1pxs6nkmmpanh4dbf8bw1ni98jlm5-auto.master
Oct 03 18:31:47 hn automount[972]: using kernel protocol version 5.02
Oct 03 18:31:47 hn automount[972]: lookup_nss_read_master: reading master file /nix/store/z1s1pxs6nkmmpanh4dbf8bw1ni98jlm5-auto.master
Oct 03 18:31:47 hn automount[972]: do_init: parse(sun): init gathered global options: (null)
Oct 03 18:31:47 hn automount[972]: open_mount:294: parse(sun): cannot open mount module nfs (/nix/store/m76x0vvya05i44ayxns6vc3fqly91q4k-autofs-5.1.3/lib/autofs/mount_nfs.so: undefined symbol: xdr_exports)
Oct 03 18:31:47 hn automount[972]: lookup(file): failed to open parse context
Oct 03 18:31:47 hn automount[972]: no mounts in table
```

even before I try to use this mount. `/net` is not mounted at all:

```
% mount | grep /net
cgroup on /sys/fs/cgroup/net_cls type cgroup (rw,nosuid,nodev,noexec,relatime,net_cls)
```

I guess, test by @sometimes-i-send-pull-requests can be simplified with this further.
