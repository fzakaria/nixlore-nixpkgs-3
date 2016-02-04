From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Curl sources cannot be downloaded
Date: Thu, 04 Feb 2016 13:20:01 +0000
Message-ID: <12816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12816
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downloading the curl sources currently fails on staging (maybe also elsewhere):

```
$ nix-build -A curl.src $hc -j1
these derivations will be built:
  /nix/store/cb4a7fcxh6jxrw40ibjw3i0x4hl3jf76-curl-7.47.0.tar.bz2.drv
building path(s) ‘/nix/store/myx56s2m67dnrb025kkj4r6yqkqhvz5p-curl-7.47.0.tar.bz2’

trying http://curl.haxx.se/download/curl-7.47.0.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   319  100   319    0     0   3198      0 --:--:-- --:--:-- --:--:--  4984
curl: (1) Protocol "https" not supported or disabled in libcurl
error: cannot download curl-7.47.0.tar.bz2 from any mirror
```

This is because http://curl.haxx.se redirects to https://curl.haxx.se, and our bootstrap curl doesn't have https support.

Possible fixes:
- Use Nix's builtin fetchurl. Then we can even get rid of curl in the bootstrap tools. (The only downside is that it doesn't have mirror:// support.)
- Switch to a http mirror.
- Update the bootstrap tools to include a https-capable curl.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12816
