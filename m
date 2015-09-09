From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox 5.0 breaks /dev/vboxusb permissions
Date: Wed, 09 Sep 2015 01:15:57 +0000
Message-ID: <9736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9736
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# virtualbox 5.0 breaks /dev/vboxusb permissions

after 2 hours of debugging:

```
crw-rw----   1 root vboxusers  10,  58  9. Sep 00:04 vboxdrv
crw-rw-rw-   1 root root       10,  57  9. Sep 00:04 vboxdrvu
crw-rw----   1 root vboxusers  10,  56  9. Sep 00:04 vboxnetctl
drwxr-x---   4 root vboxusers       80  9. Sep 00:14 vboxusb/
```

i found the vboxusb permissions to be wrong in /dev/vboxusb/*
- **dirs** need to be 0750 root:vboxusers and the 
- **nodes** need to be 0660 root:vboxusers.

this was the case before i switched to:
  16.03pre68239.bd84eba (Dingo)

the permission problem is also shown when doing this as root:

```
VBoxManage list usbhost
```

vs. doing this as normal user, where the list was empty.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9736
