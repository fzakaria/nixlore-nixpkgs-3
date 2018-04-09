From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: absence of /etc/iproute2/rt_tables
Date: Mon, 09 Apr 2018 08:55:03 +0000
Message-ID: <38638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38638
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I need to do some source routing as explained in http://www.tldp.org/HOWTO/Adv-Routing-HOWTO/lartc.rpdb.simple.html
My scripts create route aliases dynamically via

`echo "$NUM  $DEVICE_IFACE" >> /etc/iproute2/rt_tables`
but the file doesn't exist on nixos (well it is in /nix/store/28mwpyfh46m5l8wc3ia5p5cnnf90fvcx-iproute2-4.15.0/etc/iproute2/rt_tables) but ip will read from /etc/iproute2/rt_tables

As I want to edit it dynamically it can't be a module, but a package can't write in /etc so how can I copy /nix/store/28mwpyfh46m5l8wc3ia5p5cnnf90fvcx-iproute2-4.15.0/etc/iproute2/rt_tables to /etc/iproute2/rt_tables once, as a post-install step/nixos-rebuild ?

### Steps to reproduce

`strace -olog -f  ip route show table toto`
will give
```
7982  openat(AT_FDCWD, "/etc/iproute2/rt_tables", O_RDONLY) = -1 ENOENT (No such file or directory)
7982  open("/etc/iproute2/rt_tables.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
7982  write(2, "Error: argument \"toto\" is wrong:"..., 60) = 60
```






## Technical details
On nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38638
