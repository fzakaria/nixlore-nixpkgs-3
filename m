From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qBittorrent crashes on startup
Date: Sun, 25 Aug 2019 12:23:28 +0000
Message-ID: <67437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67437
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

qBittorrent crashes on startup, after it loads all the torrents.

**To Reproduce**
Steps to reproduce the behavior:
1. Start qbittorrent on nixpkgs master, with many trackers listed in the sidebar
2. Observe crash after it loads all the torrents

**Additional context**
```
qBittorrent version: v4.1.7

Caught signal: SIGSEGV
Stack trace:
  /nix/store/wbmnvvclpcm4d6fbkm1qmri9v5vyb1ma-qtbase-5.12.0/lib/libQt5Network.so.5 : ()+0xa0944  [0x7f79efba6944]
  /nix/store/wbmnvvclpcm4d6fbkm1qmri9v5vyb1ma-qtbase-5.12.0/lib/libQt5Network.so.5 : ()+0x9f28c  [0x7f79efba528c]
  /nix/store/wbmnvvclpcm4d6fbkm1qmri9v5vyb1ma-qtbase-5.12.0/lib/libQt5Core.so.5 : QObject::event(QEvent*)+0xe2  [0x7f79ef8370c2]
  /nix/store/wbmnvvclpcm4d6fbkm1qmri9v5vyb1ma-qtbase-5.12.0/lib/libQt5Widgets.so.5 : QApplicationPrivate::notify_helper(QObject*, QEvent*)+0x9c  [0x7f79f048517c]
  /nix/store/wbmnvvclpcm4d6fbkm1qmri9v5vyb1ma-qtbase-5.12.0/lib/libQt5Widgets.so.5 : QApplication::notify(QObject*, QEvent*)+0x2f0  [0x7f79f048c700]
  /run/current-system/sw/bin/qbittorrent : Application::notify(QObject*, QEvent*)+0x22  [0x4f3c82]
  /nix/store/wbmnvvclpcm4d6fbkm1qmri9v5vyb1ma-qtbase-5.12.0/lib/libQt5Core.so.5 : QCoreApplication::notifyInternal2(QObject*, QEvent*)+0x118  [0x7f79ef8067f8]
  /nix/store/wbmnvvclpcm4d6fbkm1qmri9v5vyb1ma-qtbase-5.12.0/lib/libQt5Core.so.5 : QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*)+0x1a7  [0x7f79ef809357]
  /nix/store/wbmnvvclpcm4d6fbkm1qmri9v5vyb1ma-qtbase-5.12.0/lib/libQt5Core.so.5 : ()+0x2f81c3  [0x7f79ef8641c3]
  /nix/store/hw50i4g23gpxrcvi827qzj5iqpihpfar-glib-2.60.4/lib/libglib-2.0.so.0 : g_main_context_dispatch()+0x2e7  [0x7f79ec8218e7]
  /nix/store/hw50i4g23gpxrcvi827qzj5iqpihpfar-glib-2.60.4/lib/libglib-2.0.so.0 : ()+0x51b20  [0x7f79ec821b20]
  /nix/store/hw50i4g23gpxrcvi827qzj5iqpihpfar-glib-2.60.4/lib/libglib-2.0.so.0 : g_main_context_iteration()+0x2c  [0x7f79ec821bac]
  /nix/store/wbmnvvclpcm4d6fbkm1qmri9v5vyb1ma-qtbase-5.12.0/lib/libQt5Core.so.5 : QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>)+0x5f  [0x7f79ef8637df]
  /nix/store/wbmnvvclpcm4d6fbkm1qmri9v5vyb1ma-qtbase-5.12.0/lib/libQt5Core.so.5 : QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>)+0x13a  [0x7f79ef804b1a]
  /nix/store/wbmnvvclpcm4d6fbkm1qmri9v5vyb1ma-qtbase-5.12.0/lib/libQt5Core.so.5 : QThread::exec()+0x6a  [0x7f79ef61e8ba]
  /nix/store/wbmnvvclpcm4d6fbkm1qmri9v5vyb1ma-qtbase-5.12.0/lib/libQt5Core.so.5 : ()+0xb4062  [0x7f79ef620062]
  /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libpthread.so.0 : ()+0x7ef7  [0x7f79ef552ef7]
  /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libc.so.6 : clone()+0x3f  [0x7f79eeebc22f]
```
I believe this regressed with the Qt version bump in https://github.com/NixOS/nixpkgs/pull/66381

Upstream bugs are https://github.com/qbittorrent/qBittorrent/issues/11046 and https://github.com/qbittorrent/qBittorrent/issues/11071

Workaround: disable tracker favicon fetching in the config:
```
[GUI]
DownloadTrackerFavicon=false
```
**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.67-hardened, NixOS, 19.09.git.9c8da6d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-18.09.1922.97e0d53d669"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67437
