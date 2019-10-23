From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos tries to start/stop "-.mount" target
Date: Wed, 23 Oct 2019 08:48:10 +0000
Message-ID: <4002.c545338963@nixpkgs.nixlore.dev>
In-Reply-To: <4002@nixpkgs.nixlore.dev>
References: <4002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4002#issuecomment-545338963
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar. Excerpt:

```
...
...
...
building '/nix/store/l9g0nd6vrkrhpqsm97rc46vm9k2807z0-nixos-system-Nix_Desk-19.09.840.8bf142e001b.drv'...
updating GRUB 2 menu...
NOT restarting the following changed units: systemd-fsck@dev-disk-by\x2dlabel-500_boot.service
activating the configuration...
setting up /etc...
reloading user units for zx...
logout
setting up tmpfiles
[/etc/tmpfiles.d/var.conf:19] Duplicate line for path "/var/cache", ignoring.
reloading the following units: dbus.service
restarting the following units: polkit.service
Failed to restart polkit.service: Unit -.mount is masked.
Failed to start basic.target: Unit -.mount is masked.
Failed to start graphical.target: Unit -.mount is masked.
Failed to start local-fs.target: Unit library.mount is masked.
Failed to start multi-user.target: Unit -.mount is masked.
Failed to start swap.target: Unit -.mount is masked.
warning: error(s) occurred while switching to the new configuration
```

nixpkgs is **19.09.840.8bf142e001b**
