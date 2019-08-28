From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for Raspberry Pi 3B+ and the latest kernel
Date: Wed, 28 Aug 2019 10:15:51 +0000
Message-ID: <66960.c525679301@nixpkgs.nixlore.dev>
In-Reply-To: <66960@nixpkgs.nixlore.dev>
References: <66960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66960#issuecomment-525679301
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed by accident, that on some (3 out of 5) 3B+ it takes a very long time (3+ minutes) until there is HDMI output after uboot.

This from one of the slow ones
```
# systemd-analyze critical-chain multi-user.target
The time when unit became active or started is printed after the "@" character.
The time the unit took to start is printed after the "+" character.

multi-user.target @3min 9.547s
└─network-online.target @3min 9.546s
  └─dhcpcd.service @3min 2.733s +6.808s
    └─basic.target @3min 2.608s
      └─sockets.target @3min 2.592s
        └─dbus.socket @3min 2.570s
          └─sysinit.target @3min 2.533s
            └─systemd-timesyncd.service @3min 1.095s +1.421s
              └─systemd-tmpfiles-setup.service @3min 969ms +73ms
                └─local-fs.target @3min 949ms
                  └─boot.mount @3min 870ms +65ms
                    └─systemd-fsck@dev-disk-by\x2dlabel-NIXOS_BOOT.service @57.699s +2min 3.136s
                      └─dev-disk-by\x2dlabel-NIXOS_BOOT.device @5.635s
```
Here is one that boots faster:
```
# systemd-analyze critical-chain multi-user.target
The time when unit became active or started is printed after the "@" character.
The time the unit took to start is printed after the "+" character.

multi-user.target @17.003s
└─network-online.target @17.001s
  └─dhcpcd.service @10.014s +6.976s
    └─basic.target @9.992s
      └─sockets.target @9.976s
        └─dbus.socket @9.960s
          └─sysinit.target @9.883s
            └─systemd-timesyncd.service @8.482s +1.376s
              └─systemd-tmpfiles-setup.service @8.350s +75ms
                └─local-fs.target @8.329s
                  └─boot.mount @8.205s +110ms
                    └─systemd-fsck@dev-disk-by\x2dlabel-NIXOS_BOOT.service @7.874s +287ms
                      └─dev-disk-by\x2dlabel-NIXOS_BOOT.device @6.689s
```
I also see a lot of these messages in the ringbuffer (only on the slower ones) and they stop right before there is hdmi output:
```
[   38.368317] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [CRTC:116:crtc-2] flip_done timed out
[   48.608315] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [CONNECTOR:29:HDMI-A-1] flip_done timed out
[   58.848312] [drm:drm_atomic_helper_wait_for_dependencies [drm_kms_helper]] *ERROR* [PLANE:113:plane-20] flip_done timed out
[   69.088293] [drm:drm_atomic_helper_wait_for_flip_done [drm_kms_helper]] *ERROR* [CRTC:116:crtc-2] flip_done timed out
```

All of them use regular `linuxPackages`.
