From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding an incorrect(?) fileSystem."/foo/bar" with fsType "bindfs" results in a killed SSH connection
Date: Sun, 17 Jul 2016 19:32:09 +0000
Message-ID: <17047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17047
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the properties I expect to hold is that if an SSH session is used during a configuration that after a `nixos-rebuild switch` this same SSH session is still working. 

That is, I would not expect the following to happen. 

```
nixos-rebuild switch                                               
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/kq2zl5zngk0laps6j9x93fc6pmvmp9ps-etc-fstab.drv
  /nix/store/ip1bgsr8bb71nxmhvnx8x0iiryavnb02-etc.drv
  /nix/store/qrrdpdm6rciajdh3zbkar3a8vj1h2qx7-nixos-system-nixos-16.03.1083.d745044.drv
building path(s) ‘/nix/store/c3mi1nj39ykpbfxjvs2akfch780gk0sf-etc-fstab’
building path(s) ‘/nix/store/fqs8a3r47nnraa693q879qfbz9m59bvw-etc’
building path(s) ‘/nix/store/42g9cvxv32hixmigimwf8z1v8kmjidsd-nixos-system-nixos-16.03.1083.d745044’
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
A dependency job for local-fs.target failed. See 'journalctl -xe' for details.
Job for multi-user.target canceled.
Shared connection to foo.bar.org closed.
```

`journalctl -xe` isn't actually visible (which makes the error message rather silly), because I am locked out of the machine. 

I am not sure whether local access is also broken (I can imagine that the other file systems are not mounted now) in this state. 

Really "bad" configurations should by default not be possible. There are assertions for configurations where you don't have SSH keys for example too.

Update: apparently mount says: `unknown filesytem type "bindfs"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17047
