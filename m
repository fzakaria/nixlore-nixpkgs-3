From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to enable the fwupd-service after upgrade to 1.0.4
Date: Sun, 18 Feb 2018 16:23:06 +0000
Message-ID: <35072.c366527427@nixpkgs.nixlore.dev>
In-Reply-To: <35072@nixpkgs.nixlore.dev>
References: <35072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35072#issuecomment-366527427
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The timeout seems to be fine with 1.0.5.

I also corrected the spelling on https://github.com/NixOS/nixpkgs/pull/35065/files#diff-750416aae8651c0c3ecbfd082be56be5R48 to get the following log:
```
running tests
ninja: Entering directory `/tmp/nix-build-fwupd-1.0.5.drv-0/fwupd-1.0.5/build'
ninja: no work to do.
 1/11 fwupd-exported-api                      OK       0.01 s
 2/11 fwupd-self-test                         FAIL     0.02 s
 3/11 fu-self-test                            OK       4.98 s
 4/11 dfu-self-test                           OK       0.03 s
 5/11 raspberrypi-self-test                   OK       0.02 s
 6/11 nitrokey-self-test                      OK       0.02 s
 7/11 udev-self-test                          OK       0.01 s
 8/11 unifying-self-test                      OK       0.01 s
 9/11 thunderbolt-self-test                   OK       5.60 s
10/11 dell-self-test                          OK       0.02 s
11/11 synapticsmst-self-test                  OK       0.02 s

OK:        10
FAIL:       1
SKIP:       0
TIMEOUT:    0


The output from the failed tests:

 2/11 fwupd-self-test                         FAIL     0.02 s

--- command ---
/tmp/nix-build-fwupd-1.0.5.drv-0/fwupd-1.0.5/build/libfwupd/fwupd-self-test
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

Full log written to /tmp/nix-build-fwupd-1.0.5.drv-0/fwupd-1.0.5/build/meson-logs/testlog.txt
builder for ‘/nix/store/kdrzm4wqh0ncf2sgr111w90dkl1plm5k-fwupd-1.0.5.drv’ failed with exit code 1
error: build of ‘/nix/store/kdrzm4wqh0ncf2sgr111w90dkl1plm5k-fwupd-1.0.5.drv’ failed
```
