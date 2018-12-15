From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AppImage NextCloud crashes
Date: Sat, 15 Dec 2018 19:09:46 +0000
Message-ID: <52259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52259
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`appimage-run` starts the NextCloud image, shows the window, then crash after few seconds

Console output
```sh
appimage-run Nextcloud-2.5.1-x86_64.AppImage
Received signal 11 <unknown> 000000000000
#0 0x7f007520c6af <unknown>
#1 0x7f0073c3b8c5 <unknown>
#2 0x7f007520cbbe <unknown>
#3 0x7f0071462c50 <unknown>
#4 0x7f00714af311 __GI___libc_free
#5 0x7f0070bbc988 BIO_free
#6 0x7f0070bbd3f4 BIO_free_all
#7 0x7f004e96bc17 SSL_free
#8 0x7f007344d2ca <unknown>
#9 0x7f0073430228 <unknown>
#10 0x7f0073433bc1 <unknown>
#11 0x7f00723be829 QMetaObject::activate()
#12 0x7f00733fe628 QAbstractSocket::disconnectFromHost()
#13 0x7f0073433f51 QSslSocket::close()
#14 0x7f00733a409d <unknown>
#15 0x7f00733ac3b9 <unknown>
#16 0x7f00733ae7bb <unknown>
#17 0x7f00723be829 QMetaObject::activate()
#18 0x7f00733fdfc1 QAbstractSocket::error()
#19 0x7f00734503bb <unknown>
#20 0x7f0073450e86 <unknown>
#21 0x7f0073433c21 <unknown>
#22 0x7f00723be829 QMetaObject::activate()
#23 0x7f00733fecc3 <unknown>
#24 0x7f00733fed7c <unknown>
#25 0x7f00734126c1 <unknown>
#26 0x7f0072e0bc4c QApplicationPrivate::notify_helper()
#27 0x7f0072e132c7 QApplication::notify()
#28 0x7f0072391ad8 QCoreApplication::notifyInternal2()
#29 0x7f00723e94ed <unknown>
#30 0x7f006fa42f47 g_main_context_dispatch
#31 0x7f006fa43180 g_main_context_iterate.isra.26
#32 0x7f006fa4320c g_main_context_iteration
#33 0x7f00723e888b QEventDispatcherGlib::processEvents()
#34 0x7f007238fe6a QEventLoop::exec()
#35 0x7f00721b9594 QThread::exec()
#36 0x7f00721c46d7 <unknown>
#37 0x7f00712165a7 start_thread
#38 0x7f007152022f __GI___clone
  r8: 0000000000000000  r9: 000055ad44318380 r10: 0000000000000547 r11: 000000000000000b
 r12: 00007effdc0071a0 r13: 00007f0073433970 r14: 0000000000000020 r15: 00007f00157f8320
  di: 532d383231534541  si: 00007f0070d378c4  bp: 0000000000000000  bx: 00007effdc00b390
  dx: 0000000000000063  ax: 0000000000000000  cx: 00007f00157f80ac  sp: 00007f00157f8170
  ip: 00007f00714af311 efl: 0000000000010206 cgf: 002b000000000033 erf: 0000000000000000
 trp: 000000000000000d msk: 0000000000000000 cr2: 0000000000000000
[end of stack trace]
Calling _exit(1). Core file will not be generated.
```
### Steps to reproduce
1. [Download AppImage from the officilal NextCloud website](https://nextcloud.com/install/#install-clients)
2. install `appimage-run`
3. run `appimage-run Nextcloud-2.5.1-x86_64.AppImage`

## Technical details

`nix-shell -p nix-info --run "nix-info -m"`
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.88, NixOS, 18.09.1676.7e88992a8c7 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(pinage404): `"nixos-18.09.1676.7e88992a8c7, nixos-unstable-19.03pre162671.44b02b52ea6, unstable"`
 - channels(root): `"nixos-18.09.1676.7e88992a8c7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52259
