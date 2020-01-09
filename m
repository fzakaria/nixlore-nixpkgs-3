From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Debian url source in vmTools yields 404
Date: Thu, 09 Jan 2020 21:14:08 +0000
Message-ID: <77396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77396
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The download urls for debian packages in `vmTools.diskImageFuns.debian9i386` are dead.

### Steps to reproduce

```
nix-build nixos/tests/os-prober.nix
```
Output excerpt:
```
trying http://ftp.debian.org/debian/pool/main/b/base-files/base-files_9.9+deb9u9_i386.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying http://archive.debian.org/debian-archive/debian/pool/main/b/base-files/base-files_9.9+deb9u9_i386.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying ftp://ftp.funet.fi/pub/mirrors/ftp.debian.org/debian/pool/main/b/base-files/base-files_9.9+deb9u9_i386.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (28) Timeout was reached

trying ftp://ftp.nl.debian.org/debian/pool/main/g/gettext/gettext-base_0.19.8.1-2_i386.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (78) RETR response: 550

trying ftp://ftp.ru.debian.org/debian/pool/main/g/gettext/gettext-base_0.19.8.1-2_i386.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
```

Happens on nixpkgs e0470e11c7a02f9e6e70f5ec5e1d9470c742b396 (nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77396
