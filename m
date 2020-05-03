From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libguestfs-with-appliance does a build while it can wrap
Date: Sun, 03 May 2020 07:37:54 +0000
Message-ID: <86633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86633
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`libguestfs` has a separate `libguestfs-appliance` as well as a `libguestfs-with-appliance` attribute. The first one is built by Hydra and the second one is trivial; the third one does a full build.

Instead, why not make `libguestfs-with-appliance` be something like

```sh
#!/bin/sh
export LIBGUESTFS_PATH=${libguestfs-appliance}
${libguestfs}/bin/guestmount "$@"
```

no rebuild needed.

This works for me in my tiny test but I don't know about further implications, I only use libguestfs for this one guestmount command.

Thoughts @volth ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86633
