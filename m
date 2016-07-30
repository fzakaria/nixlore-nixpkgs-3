From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chrome debs from which we extract flash fail to download
Date: Sat, 30 Jul 2016 20:52:52 +0000
Message-ID: <17389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17389
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

@aszlig, it seems that the `deb` files we extract flash from don't seem to be there anymore. The `mirror.pcbeta.com` DNS entry does not even exist.
### Steps to reproduce
```
$ nix-build -E 'with import <nixpkgs> { config.chromium.enablePepperFlash = true; }; chromium'
these derivations will be built:
  /nix/store/vzmrqcj2jiik7zcwarczxg4cy1bn944x-google-chrome-stable_51.0.2704.103-1_amd64.deb.drv
  /nix/store/x64xp98v7jdv8hl4bjd9n0kxa5anng8n-chromium-binary-plugins.drv
  /nix/store/6aqb6c4w8rx3ihq8f5zp54ni3l4vlc2q-chromium-51.0.2704.103.drv
building path(s) ‘/nix/store/ywyi3jwy43iqzi1vxgm7s4wa5i2kab41-google-chrome-stable_51.0.2704.103-1_amd64.deb’

trying https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_51.0.2704.103-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404

trying http://95.31.35.30/chrome/pool/main/g/google-chrome-stable/google-chrome-stable_51.0.2704.103-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying http://mirror.pcbeta.com/google/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_51.0.2704.103-1_amd64.deb
Warning: Transient problem: timeout Will retry in 1 seconds. 3 retries left.
Warning: Transient problem: timeout Will retry in 2 seconds. 2 retries left.
Warning: Transient problem: timeout Will retry in 4 seconds. 1 retries left.
curl: (6) Couldn't resolve host 'mirror.pcbeta.com'

trying http://repo.fdzh.org/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_51.0.2704.103-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   185  100   185    0     0    317      0 --:--:-- --:--:-- --:--:--   348
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download google-chrome-stable_51.0.2704.103-1_amd64.deb from any mirror
builder for ‘/nix/store/vzmrqcj2jiik7zcwarczxg4cy1bn944x-google-chrome-stable_51.0.2704.103-1_amd64.deb.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/x64xp98v7jdv8hl4bjd9n0kxa5anng8n-chromium-binary-plugins.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6aqb6c4w8rx3ihq8f5zp54ni3l4vlc2q-chromium-51.0.2704.103.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6aqb6c4w8rx3ihq8f5zp54ni3l4vlc2q-chromium-51.0.2704.103.drv’ failed
```
## Technical details
- Nixpkgs version: 2fa9bd5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17389
