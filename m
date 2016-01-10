From: "sephalon" <sephalon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gvfs-mount fails
Date: Sun, 10 Jan 2016 17:22:41 +0000
Message-ID: <12302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12302
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble using GVfs on my Gnome 3 system. For example:

```
$ gvfs-mount ftp://ftp.gnu.org/
Error mounting location: volume doesn't implement mount
```

WebDAV fails in the same manner. For device file mounts I get:

```
$ gvfs-mount --device=/dev/sda1
No volume for device file /dev/sda1
```

Device file mounts and `--list` also end up with this error; not sure if this is related:

```
Error creating proxy: The connection is closed (g-io-error-quark, 18)
```

Interestingly enough, local mounts (disks and MTP) in Gnome Files work nicely. However when mounting e.g. a WebDAV share, I get:

```
Unhandled error message: Message did not receive a reply (timeout by message bus)
```

I'm running `16.03.git.93d8671M (Emu)` with `services.xserver.desktopManager.gnome3.enable = true`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12302
