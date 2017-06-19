From: "drawnwren" <drawnwren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox Flash Plugin version typo?
Date: Mon, 19 Jun 2017 00:47:00 +0000
Message-ID: <26704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26704
X-GitHub-Login: drawnwren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Using unstable, I get a 404 on Firefox's Flash plugin.

### Steps to reproduce
Firefox.enableAdobeFlash = true;
nixos-rebuild
```
these derivations will be built:
  /nix/store/8j41swhfz47fs0nz6lq5i70zf9pz7ynj-flash_player_npapi_linux.x86_64.tar.gz.drv
  /nix/store/q5vn719lmhxcjlic12mzk860ddd6nsps-flashplayer-25.0.0.171.drv
  /nix/store/hyfnkbxmqibc5vbjgxqkqxav7kj45qy0-firefox-53.0.3.drv
  /nix/store/rs5ig5bc5lljk62jkx78wf5vj6ma3q7b-system-path.drv
  /nix/store/1pfwassrwqy5yajnvwvkf161bcw1nzwc-dbus-1.drv
  /nix/store/8694msij660km1yj8fxlxrif6l8vq1h9-unit-polkit.service.drv
  /nix/store/9rlyafq8887y5dpj9q1zchiaq69p3q4y-unit-dbus.service.drv
  /nix/store/q4c35j92afv6smwa4zq3s1gs7yhbyrqf-unit-systemd-fsck-.service.drv
  /nix/store/5l2mmgcqhh3162418wb87vrb6p9whf4j-system-units.drv
  /nix/store/fd94xsy1n4ldh9yp687j2wcz8zr3y1ns-user-units.drv
  /nix/store/x0z8pc7mj3ljrfwbwffwdl20v99x0715-etc.drv
  /nix/store/dcpn6g4y97s12q97jckdsp54k4qvsx4d-nixos-system-zero-17.03.1316.412b0a17aa.drv
building path(s) ‘/nix/store/xkk9gqm70la86myin3213b82f63vdw6y-flash_player_npapi_linux.x86_64.tar.gz’

trying https://fpdownload.adobe.com/get/flashplayer/pdc/25.0.0.171/flash_player_npapi_linux.x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download flash_player_npapi_linux.x86_64.tar.gz from any mirror
```
It looks like it is trying to get version 25.0.0.171 instead of 26.0.0.171 (the most recent one.) Where does Firefox get the version number for Flash?

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) NixOS: 17.03.1316.412b0a17aa (Gorilla)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) "17.03.1316.412b0a17aa"
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`) false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26704
