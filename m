From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add new input method: fcitx-libpinyin
Date: Sun, 02 Oct 2016 05:03:12 +0000
Message-ID: <18495.c250953938@nixpkgs.nixlore.dev>
In-Reply-To: <18495@nixpkgs.nixlore.dev>
References: <18495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18495#issuecomment-250953938
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yshui I tried it but getting a segfault as soon as I type a character:

```
Oct 02 13:53:03 nixos xsession[921]: FCITX 4.2.9.1 -- Get Signal No.: 11
Oct 02 13:53:03 nixos xsession[921]: Date: try "date -d @1475383983" if you 
are using GNU date ***
Oct 02 13:53:03 nixos xsession[921]: ProcessID: 965
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/p9jfbh0acyrrfya22i6ld5pgrp2lhhw2-fcitx-with-plugins-4.2.9.1/bin/fcitx[0x40173f]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib64/libc.so.6(+0x33240)[0x7f83637d9240]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/5v7w3fdaz4whpfz63fwr2bsy09b5spqm-libpinyin-1.6.0/lib/libpinyin.so.9(pinyin_parse_more_full_pinyins+0x62)[0x7f8351b55702]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/p9jfbh0acyrrfya22i6ld5pgrp2lhhw2-fcitx-with-plugins-4.2.9.1//lib/fcitx/fcitx-libpinyin.so(+0x5201)[0x7f8351de1201]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/vcbkd5wh75825pvjbiclgbs9nla059qm-fcitx-4.2.9.1/lib/libfcitx-core.so.0(FcitxInstanceProcessKey+0x719)[0x7f83643a38f9]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/p9jfbh0acyrrfya22i6ld5pgrp2lhhw2-fcitx-with-plugins-4.2.9.1//lib/fcitx/fcitx-xim.so(+0x4d77)[0x7f8350b92d77]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/p9jfbh0acyrrfya22i6ld5pgrp2lhhw2-fcitx-with-plugins-4.2.9.1//lib/fcitx/fcitx-xim.so(+0x3e8f)[0x7f8350b91e8f]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/p9jfbh0acyrrfya22i6ld5pgrp2lhhw2-fcitx-with-plugins-4.2.9.1//lib/fcitx/fcitx-xim.so(+0xc65c)[0x7f8350b9a65c]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/p9jfbh0acyrrfya22i6ld5pgrp2lhhw2-fcitx-with-plugins-4.2.9.1//lib/fcitx/fcitx-xim.so(+0xcdb0)[0x7f8350b9adb0]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/p9jfbh0acyrrfya22i6ld5pgrp2lhhw2-fcitx-with-plugins-4.2.9.1//lib/fcitx/fcitx-xim.so(+0xf90b)[0x7f8350b9d90b]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/p9jfbh0acyrrfya22i6ld5pgrp2lhhw2-fcitx-with-plugins-4.2.9.1//lib/fcitx/fcitx-x11.so(+0x2d76)[0x7f835b2b0d76]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/p9jfbh0acyrrfya22i6ld5pgrp2lhhw2-fcitx-with-plugins-4.2.9.1//lib/fcitx/fcitx-x11.so(+0x3033)[0x7f835b2b1033]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/vcbkd5wh75825pvjbiclgbs9nla059qm-fcitx-4.2.9.1/lib/libfcitx-core.so.0(+0x9886)[0x7f8364398886]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/vcbkd5wh75825pvjbiclgbs9nla059qm-fcitx-4.2.9.1/lib/libfcitx-core.so.0(FcitxInstanceRun+0x3f)[0x7f83643990bf]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/p9jfbh0acyrrfya22i6ld5pgrp2lhhw2-fcitx-with-plugins-4.2.9.1/bin/fcitx[0x40110c]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib64/libc.so.6(__libc_start_main+0xf0)[0x7f83637c62e0]
Oct 02 13:53:03 nixos xsession[921]: 
/nix/store/p9jfbh0acyrrfya22i6ld5pgrp2lhhw2-fcitx-with-plugins-4.2.9.1/bin/fcitx(_start+0x2a)[0x40118a]
```

Does this happen on your setup too?
