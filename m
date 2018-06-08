From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: file 5.33 confuses ELF shared libraries as executables [was: patchelf: cannot find section .interp on Citrix Receiver after some upgrades]
Date: Fri, 08 Jun 2018 23:19:19 +0000
Message-ID: <41729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41729
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building Citrix Receiver on `master` yields a patchelf error: `cannot find section .interp`.

I've git bisected as much as I could and got it down to these possible culprits:

[991e00848896824c39366788dd6753b936d91331] Merge pull request #39063 from r-ryantm/auto-update/file
[13662bcda0a711863a017e0328e85b1c3edeb788] Merge pull request #39051 from r-ryantm/auto-update/geoclue
[ef59ab133c23e7803c5bec2c4248bf712809685c] Merge pull request #38732 from r-ryantm/auto-update/gdbm
[0934f68340982d2c380146cc62b4f9f2b4fd3cb5] Merge pull request #36486 from ryantm/auto-update/c-ares
[0b4f002a51d3324c387a5e2ab74419c44c6e2db2] Merge pull request #37058 from ryantm/auto-update/libxml2
[15041489ba38aa2479617c08cd94c94da4abe6ae] Merge pull request #37028 from ryantm/auto-update/itstool
[9f9cef97c2f3ba45d3651f1739b98337b9a6b033] Merge pull request #37343 from ryantm/auto-update/v4l-utils
[ec04583a144dc6c4e05d0d4bb3f328b75ffd00c2] Merge pull request #37621 from ivan-tkatchev/boost-static-fix
[13fb4458c2e322d1efb39848285afc095e03bd01] Merge pull request #37578 from ryantm/auto-update/xkeyboard-config
[1cda1182af41c14ffb431c871ebc8ea6499dd157] Merge pull request #36695 from ryantm/auto-update/soxr
[87c36103d671adb43414fc737230e6d738178646] Merge pull request #36961 from ryantm/auto-update/audit
[fd98d4acd2bc1fa53586cee262269a43fc4ad447] Merge pull request #37476 from ryantm/auto-update/libjpeg
[aaf4723acbe3c8142bf1f4d6716ba06fb5556053] Merge pull request #37470 from ryantm/auto-update/libcap-ng
[542412ec7a6c759acc9c8950c0725fa5c32b2cfe] Merge pull request #37976 from Izorkin/mariadb-connector-c-2.3.5
[319c14e46ba6b4300d2414a6046ea5c6fd371e84] Merge pull request #38206 from r-ryantm/auto-update/libdvdcss
[b26d3d2da0046c86c67517dac0d4443ee3b108fc] Merge pull request #38520 from r-ryantm/auto-update/libuv
[98dbeaa7b7940ae2df975736fcb999a5e7916dc1] Merge pull request #38336 from marsam/feature/update-ruby
[636db4fc58f69f34141af350d3395bb0632fdb4e] Merge pull request #38332 from r-ryantm/auto-update/gnused
[67f1ee7c55c0f2e1fe12adac7d8b68794bb1eb91] Merge pull request #38212 from r-ryantm/auto-update/libwacom
[3b64128b3d8527219bc2df88905168c6bfa8123a] Merge pull request #38224 from r-ryantm/auto-update/harfbuzz-icu
[f0640ab0c62154c7ac1aaa0dd28f3bdaa4676e25] Merge pull request #38290 from r-ryantm/auto-update/libidn
[28fb8e0944049792cb96526d797a1c7283c0ff5a] Merge pull request #38211 from r-ryantm/auto-update/libevdev
[8794c833783c807e59248c6e7af12de378fc1407] Merge pull request #38202 from r-ryantm/auto-update/libinput
[2bd799940ea6b5b9035e4b35aa68143ae54c8d58] Merge pull request #38199 from r-ryantm/auto-update/nspr
[9ee69c27c9b300154f1b26c1c21737cf000656cf] llvm: remove libedit from clang
[7b73c7f49a0a4673987b661b9d679ec595704d89] clang: only link if LLVMgold exists
[9487244703af5102ad4097de11b962a2df9f0ee9] Merge remote-tracking branch 'strager/fix-clang' into staging
[1151597e84951413644631c9e34c8100bc16e1b4] Merge pull request #38974 from Mic92/nss
[11fd378f73898fe53db75f2cf6e59bf351d6c187] gnupatch: fix CVE-2018-6951
[02b022a9b2a672a17b2c72573aa155b371362308] file: 5.32 -> 5.33
[2adc297e52413fc60299b823984b569ecc55b557] nss: 3.35 -> 3.36.1
[3e3a26e0cc3ef09c0124319b17daceeb02630050] gdbm: 1.14 -> 1.14.1
[4292c633b438c10ad45030fa656b40cf3dfd6e44] libuv: 1.19.2 -> 1.20.0
[1a35b2adc10f429afb7b81e0906d9b17156ff142] ruby: 2.5.0 -> 2.5.1
[4c1e987b95833e9f7d93498e455f6df9b3b27fdb] ruby: 2.4.3 -> 2.4.4
[972dce4dc5a75a1fcf3e2173421f5ef37bf419b2] ruby: 2.3.6 -> 2.3.7
[731d6486cb1bc35683616ac5aab95019326ea9fe] gnused: 4.4 -> 4.5
[47e497b6692f979fee1addead853c2eac102b460] libidn: 1.33 -> 1.34
[16affca0be6f32ea5b38e1c8ef2658dce9fa27de] harfbuzz-icu: 1.7.5 -> 1.7.6
[3157bd3dc91a6c87dd26ea24effc96296f2d4bc2] libxml2: 2.9.7 -> 2.9.8
[2b8ce2a8106457da1107c84a0d52942597d48413] audit: 2.8.2 -> 2.8.3
[78e23d13cd7c399147b6f04a8b3f868c7231ce20] c-ares: 1.13.0 -> 1.14.0

Any views on which could be causing the patchelf error?

### Steps to reproduce

```
$ nix-build -A citrix_receiver
[…]
Expanding certificates...
/nix/store/n23f1gn3b6k71wpxz735hckfir24ajqq-citrix-receiver-13.9.1/opt/citrix-icaclient/keystore/cacerts /build
/build
Patching executables...
Patching ELF intrepreter and rpath for /nix/store/n23f1gn3b6k71wpxz735hckfir24ajqq-citrix-receiver-13.9.1/opt/citrix-icaclient/PrimaryAuthManager
Patching ELF intrepreter and rpath for /nix/store/n23f1gn3b6k71wpxz735hckfir24ajqq-citrix-receiver-13.9.1/opt/citrix-icaclient/CHARICONV.DLL
cannot find section .interp
builder for '/nix/store/4c5nbflfzyiwr8r0f9bs25ifc02590yg-citrix-receiver-13.9.1.drv' failed with exit code 1
error: build of '/nix/store/4c5nbflfzyiwr8r0f9bs25ifc02590yg-citrix-receiver-13.9.1.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41729
