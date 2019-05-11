From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usb_modeswitch: fixes
Date: Sat, 11 May 2019 17:06:55 +0000
Message-ID: <60981.c491528135@nixpkgs.nixlore.dev>
In-Reply-To: <60981@nixpkgs.nixlore.dev>
References: <60981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60981#issuecomment-491528135
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I'm also suffering from broken `usb-modeswitch` and I have hardware to test this pull-request, I'm offering this review (per https://nixos.org/nixpkgs/manual/#reviewing-contributions-package-updates and https://nixos.org/nixpkgs/manual/#reviewing-contributions-module-updates). Note that this is a partial review as I can't follow all the changes that the patch file of brings.

##### Reviewed points (package update)

- [x] package name fits guidelines (*no change*)
- [x] package version fits guidelines (*no change*)
- [x] package build on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [ ] all depending packages build

##### Reviewed points (module update)

- [x] changes are backward compatible
- [x] removed options are declared with `mkRemovedOptionModule` (*not applicable*)
- [x] changes that are not backward compatible are documented in release notes (*not applicable*)
- [ ] module tests succeed on ARCHITECTURE
- [x] options types are appropriate (*no change*)
- [x] options description is set (*no change*)
- [x] options example is provided (*no change*)
- [ ] documentation affected by the changes is updated

##### Comments

- I tested this module with a Huawei K3765: It works as expected (but didn't before applying this pull request)
    - A few seconds after plugging in the device, the system log told me that the usb modeswitching service is started.
    - Devices `/dev/ttyUSB{0,1,2}` appeared.
    - I used `picocom` and some AT-commands to query my provider's balance.
- Tested after rebasing onto current `nixos-unstable` channel (bc94dcf500286495e3c478a9f9322debc94c4304).
- For what it's worth: I expected ModemManager to pick up the device, but ModemManager didn't auto-start -- I had to start it manually with `systemctl start ModemManager`. This is possibly due to 3f9ac24d531090a6b49afd212b5cf2b78c825b94 .
- Notifying `usb-modeswitch` co-maintainer: @marcweber
