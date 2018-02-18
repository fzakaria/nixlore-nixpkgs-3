From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to enable the fwupd-service after upgrade to 1.0.4
Date: Sun, 18 Feb 2018 15:56:11 +0000
Message-ID: <35072.c366525748@nixpkgs.nixlore.dev>
In-Reply-To: <35072@nixpkgs.nixlore.dev>
References: <35072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35072#issuecomment-366525748
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done, but I called mine `checkPhase`.

Here's the log:
```
ninja: Entering directory `/tmp/nix-build-fwupd-1.0.4.drv-0/fwupd-1.0.4/build'
ninja: no work to do.
 1/11 fwupd-exported-api                      OK       0.01 s
 2/11 fwupd-self-test                         FAIL     0.02 s
 3/11 fu-self-test                            OK       4.60 s
 4/11 dfu-self-test                           OK       0.03 s
 5/11 raspberrypi-self-test                   OK       0.03 s
 6/11 nitrokey-self-test                      OK       0.01 s
 7/11 udev-self-test                          OK       0.01 s
 8/11 unifying-self-test                      OK       0.01 s
 9/11 thunderbolt-self-test                   TIMEOUT 120.11 s
10/11 dell-self-test                          OK       0.02 s
11/11 synapticsmst-self-test                  OK       0.01 s

OK:         9
FAIL:       2
SKIP:       0
TIMEOUT:    1


The output from the failed tests:

 2/11 fwupd-self-test                         FAIL     0.02 s

--- command ---
/tmp/nix-build-fwupd-1.0.4.drv-0/fwupd-1.0.4/build/libfwupd/fwupd-self-test
--- stdout ---
/fwupd/enums: OK
/fwupd/common{machine-hash}: OK
/fwupd/release: OK
/fwupd/device: 
ColorHug2
  DeviceId:             USB:foo
  Guid:                 2082b5e0-7a64-478a-b1b2-e3404fab6dad
  Guid:                 00000000-0000-0000-0000-000000000000
  Flags:                updatable|require-ac
  Checksum:             SHA1(beefdead)
  Icon:                 input-gaming,input-mouse
  Created:              1970-01-01
  Modified:             1970-01-02
  
  [Release]
  AppstreamId:          org.dave.ColorHug.firmware
  Description:          <p>Hi there!</p>
  Version:              1.2.3
  Filename:             firmware.bin
  Checksum:             SHA1(deadbeef)
  Size:                 1.0 kB
  Uri:                  http://foo.com
  TrustFlags:           payload
OK
/fwupd/remote{download}: OK
/fwupd/remote{base-uri}: OK
/fwupd/remote{no-path}: OK
/fwupd/remote{local}: OK
/fwupd/client{remotes}: 
--- stderr ---
**
Fwupd:ERROR:../libfwupd/fwupd-self-test.c:348:fwupd_client_remotes_func: assertion failed (error == NULL): The name org.freedesktop.fwupd was not provided by any .service files (FwupdError, 10)
-------

 9/11 thunderbolt-self-test                   TIMEOUT 120.11 s

--- command ---
LD_PRELOAD='libumockdev-preload.so.0' /tmp/nix-build-fwupd-1.0.4.drv-0/fwupd-1.0.4/build/plugins/thunderbolt/thunderbolt-self-test
--- stdout ---
/thunderbolt/basic: 
--- stderr ---
ERROR: uevent_sender_send: No such device /sys/devices/domain0
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0/nvm_non_active0
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0/nvm_active0
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0/0-1
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0/0-1/nvm_non_active1
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0/0-1/nvm_active1
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0/0-3
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0/0-3/nvm_non_active3
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0/0-3/nvm_active3
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0/0-1/0-2
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0/0-1/0-2/nvm_non_active2
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0/0-1/0-2/nvm_active2
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0/0-3/0-4
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0/0-3/0-4/nvm_non_active4
ERROR: uevent_sender_send: No such device /sys/devices/domain0/0-0/0-3/0-4/nvm_active4
-------

Full log written to /tmp/nix-build-fwupd-1.0.4.drv-0/fwupd-1.0.4/build/meson-logs/testlog.txt
builder for ‘/nix/store/ncldafbsjq1i2h6rq8wcnkcbjyd5b7h3-fwupd-1.0.4.drv’ failed with exit code 2
error: build of ‘/nix/store/ncldafbsjq1i2h6rq8wcnkcbjyd5b7h3-fwupd-1.0.4.drv’ failed
(use ‘--show-trace’ to show detailed location information)
```
