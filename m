From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium-72.0.3626.121 is actually a vulnerable 72.0.3626.119
Date: Wed, 06 Mar 2019 22:57:53 +0000
Message-ID: <56998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56998
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

.119 is exploitable, .121 is [fixed](https://chromereleases.googleblog.com/2019/03/stable-channel-update-for-desktop.html). The chromium in NixOS [has version 72.0.3626.121](https://github.com/NixOS/nixpkgs/blob/01ad1729214c4bb3ef77551c3744dd0aa3f79181/pkgs/applications/networking/browsers/chromium/upstream-info.nix), but chromium itself reports .119. Is it patched or not?

`tar -xvf /nix/store/ydy3zyb4hz5dh0j4gkmdfqjlk18ra8js-chromium-72.0.3626.121.tar.xz` also shows `chromium-72.0.3626.119/`.

### Steps to reproduce

Install chromium on nixpkgs master, open chrome://version/, observe `72.0.3626.119`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56998
