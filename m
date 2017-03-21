From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kodi fails to read dvd due to missing symbol in libdvdnav
Date: Tue, 21 Mar 2017 07:20:57 +0000
Message-ID: <24153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24153
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Kodi has forked libdvdnav and other libs (libdvdcss and libdvdread). It needs to be built against those fork (eg.: https://github.com/xbmc/libdvdnav/archive/981488f.tar.gz) otherwise functionalities like reading dvd fail.

### Steps to reproduce
Try to play a dvd with kodi. Observe in the logs
```
07:37:18.626 T:140367115044032   DEBUG: GetDiskUniqueId: Trying to retrieve ID for path /dev/cdrom
07:37:18.626 T:140367115044032   DEBUG: SECTION:LoadDLL(special://xbmcbin/system/players/VideoPlayer/libdvdnav-x86_64-linux.so)
07:37:18.626 T:140367115044032   DEBUG: Loading: /nix/store/xlq3nn2j20f617471swk7nkrnmz6vgxr-kodi-17.0/lib/kodi/system/players/VideoPlayer/libdvdnav-x86_64-linux.so
07:37:18.654 T:140367115044032 WARNING: Unable to resolve: /libdvdnav-x86_64-linux.so dvdnav_get_vm, reason: /nix/store/xlq3nn2j20f617471swk7nkrnmz6vgxr-kodi-17.0/lib/kodi/system/players/VideoPlayer/libdvdnav-x86_64-linux.so: undefined symbol: dvdnav_get_vm
07:37:18.654 T:140367115044032   ERROR: Unable to resolve exports from dll special://xbmcbin/system/players/VideoPlayer/libdvdnav-x86_64-linux.so
```
Will try to submit a patch later this week.

## Technical details
* System: NixOS: 17-03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24153
