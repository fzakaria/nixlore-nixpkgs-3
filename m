From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update libvdpau to add VP9 decoding support
Date: Mon, 25 Nov 2019 22:44:01 +0000
Message-ID: <74211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74211
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently `libvdpau` 1.3 with support for VP9 decoding has been released:
https://gitlab.freedesktop.org/vdpau/libvdpau/-/releases

This could present a very interesting improvement for video streaming performance in general and might be especially useful for Google Stadia as it relies on quick video decoding to be playable.
Though I don't even know if chromium's `useVaapi` flag currently works with an NVIDIA GPU.

`vdpauinfo` was also updated to support the changes but there hasn't been an official release yet:
https://gitlab.freedesktop.org/vdpau/vdpauinfo/commits/master

The `nvidiaBeta` drivers might be required to test VP9 support:
https://www.phoronix.com/scan.php?page=news_item&px=NVIDIA-440.26-Linux-Driver

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74211
