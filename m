From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flashplayer-29.0.0.140: build fails (404)
Date: Wed, 09 May 2018 20:07:26 +0000
Message-ID: <40243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40243
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

adobe has broken the link again

```
building '/nix/store/nyplg8ssggb91w6a4xm516a6zwyrxicq-flash_player_npapi_linux.x86_64.tar.gz.drv'...
building '/nix/store/rlz9158idlhayiv09x9xkw6vijfvk2mi-hook.drv'...

trying https://fpdownload.adobe.com/get/flashplayer/pdc/29.0.0.140/flash_player_npapi_linux.x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download flash_player_npapi_linux.x86_64.tar.gz from any mirror
builder for '/nix/store/nyplg8ssggb91w6a4xm516a6zwyrxicq-flash_player_npapi_linux.x86_64.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/abh5ana97ic58fy3alli4438afk1gmbx-flashplayer-29.0.0.140.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9s8gj6sbj9f5xcbr57ph7mkka14cl7ga-firefox-59.0.2.drv': 1 dependencies couldn't be built
```

### Steps to reproduce

```
  nixpkgs.config = {
    firefox = {
     enableAdobeFlash = true;
    };
  };
```

then install `firefox`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.03.132275.2352d46904d (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132275.2352d46904d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40243
