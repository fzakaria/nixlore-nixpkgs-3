From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser-bundle-bin fails to build due to broken curl
Date: Sun, 24 Mar 2019 15:15:23 +0000
Message-ID: <58210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58210
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Attempting to install tor-browser-bundle-bin fails as the following URLs cannot be `curl`'d.

https://github.com/TheTorProject/gettorbrowser/releases/download/v8.0.6/tor-browser-linux64-8.0.6_en-US.tar.xz
https://dist.torproject.org/torbrowser/8.0.6/tor-browser-linux64-8.0.6_en-US.tar.xz

The latest release of the gettorbrowser repository appears to be v8.0.2
https://github.com/TheTorProject/gettorbrowser/releases/tag/v8.0.2

Whereas it is 8.0.8 on torproject.org

https://dist.torproject.org/torbrowser/8.0.8/

### Steps to reproduce
`nix-env -i tor-browser-bundle-bin`


## Technical details

```
➜  ~ nix-env -i tor-browser-bundle-bin
warning: there are multiple derivations named 'tor-browser-bundle-bin-8.0.6'; using the first one
installing 'tor-browser-bundle-bin-8.0.6'
these derivations will be built:
  /nix/store/0v5rk1bzr2dzp7fn3lw7sqwj4mk3fmxd-tor-browser-linux64-8.0.6_en-US.tar.xz.drv
  /nix/store/xyk2b2hxkp5dp5px7fkxmn16biabi0vy-tor-browser-bundle-bin-8.0.6.drv
building '/nix/store/0v5rk1bzr2dzp7fn3lw7sqwj4mk3fmxd-tor-browser-linux64-8.0.6_en-US.tar.xz.drv'...

trying https://github.com/TheTorProject/gettorbrowser/releases/download/v8.0.6/tor-browser-linux64-8.0.6_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://dist.torproject.org/torbrowser/8.0.6/tor-browser-linux64-8.0.6_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download tor-browser-linux64-8.0.6_en-US.tar.xz from any mirror
builder for '/nix/store/0v5rk1bzr2dzp7fn3lw7sqwj4mk3fmxd-tor-browser-linux64-8.0.6_en-US.tar.xz.drv' failed with exit code 1
cannot build derivation '/nix/store/xyk2b2hxkp5dp5px7fkxmn16biabi0vy-tor-browser-bundle-bin-8.0.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xyk2b2hxkp5dp5px7fkxmn16biabi0vy-tor-browser-bundle-bin-8.0.6.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58210
