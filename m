From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [WIP] rpm: 4.13.0-rc1 -> 4.13.0.1
Date: Tue, 28 Mar 2017 21:11:14 +0000
Message-ID: <24421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24421
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Url can't be fetched with curl or browser

Fails with personnal [Hydra](http://hydra.hydra.prunetwork.fr/build/41969/nixlog/301) .
Succeed on official hydra: https://hydra.nixos.org/job/nixpkgs/trunk/rpm.x86_64-linux

Version RPM 4.13.0-rc1 was released on September 2015: http://rpm.org/timeline.html

~~~
Log of step 301 of build 41969 of job hydra:master:manual
This is the build log of derivation /nix/store/hc5aaq8905f65xvaxxnx5yrnww29jw3x-rpm-4.13.0-rc1.tar.bz2.drv.

trying http://www.rpm.org/releases/testing/rpm-4.13.0-rc1.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   178  100   178    0     0   1063      0 --:--:-- --:--:-- --:--:--  1065

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download rpm-4.13.0-rc1.tar.bz2 from any mirror
builder for ‘/nix/store/hc5aaq8905f65xvaxxnx5yrnww29jw3x-rpm-4.13.0-rc1.tar.bz2.drv’ failed with exit code 1

~~~


###### Things done

- packages fetched from rpm.org with `nix-prefetch-url`
- new sha256hash copy-pasted

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24421
base-commit: 7ebc75a9a65b7e389a1b9467ede620de887ee4b7
