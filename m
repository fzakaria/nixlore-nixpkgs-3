From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.8.0 -> 5.8.1
Date: Sun, 13 Oct 2019 15:28:43 +0000
Message-ID: <69965.r301053108@nixpkgs.nixlore.dev>
In-Reply-To: <69965@nixpkgs.nixlore.dev>
References: <69965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69965#pullrequestreview-301053108
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-review pr 69965` [1](https://github.com/Mic92/nix-review)

  3 package failed to build:
- deepin.dde-control-center (gnome3.networkmanager_l2tp ,gnome3.networkmanager-l2tp)
  - networkmanager_strongswan (gnome3.networkmanager_l2tp ,gnome3.networkmanager-l2tp)
  - strongswanNM (gnome3.networkmanager_l2tp ,gnome3.networkmanager-l2tp)

  3 package were build:
- networkmanager-l2tp (gnome3.networkmanager_l2tp ,gnome3.networkmanager-l2tp)
  - strongswan (gnome3.networkmanager_l2tp ,gnome3.networkmanager-l2tp)
  - strongswanTNC (gnome3.networkmanager_l2tp ,gnome3.networkmanager-l2tp)

---
deeping failure is unrelated (deepin.qt5dxcb-plugin and deepin.qt5integration already failing on master).

strongswanNM failing with:
```log
configure: error: Package requirements (gthread-2.0 libnm) were not met:

No package 'gthread-2.0' found
Package 'gio-2.0', required by 'libnm', not found
```
