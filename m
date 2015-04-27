From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Curl fails with "curl: (7) Failed to connect to ... port 80: Connection refused"
Date: Mon, 27 Apr 2015 08:40:23 +0000
Message-ID: <7586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7586
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On current master branch `nixos-rebuild` fails due to a curl error:

```
curl: (7) Failed to connect to www.linuxfromscratch.org port 80: Connection refused
error: cannot download pycairo-1.10.0-waf_unpack-1.patch from any mirror
```

It's not a local network error because Chrome, Lynx, Links are able to access this file.

I can reproduce this just by running `curl http://www.linuxfromscratch.org/patches/blfs/svn/pycairo-1.10.0-waf_unpack-1.patch`

Any ideas ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7586
