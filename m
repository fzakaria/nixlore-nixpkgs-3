From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hipchat is missing libstdc++.so.6
Date: Tue, 26 Apr 2016 18:26:45 +0000
Message-ID: <15013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15013
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to start hipchat, you get following error:

```
/nix/store/nd76wygl7xmg7gsix33s13zycr492lmn-hipchat-4.0.1631/libexec/hipchat/lib/HipChat.bin: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```
### Steps to reproduce

```
hipchat
```

I was able to work around the issue using this:

```
LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/nix/store/7rgyw6h12jvgnn8dnl6b7iaz1wib3qs6-hipchat-2.2.1388/libexec/hipchat/lib/cpp hipchat
```

which as far as I can tell uses the `libstdc++.so.6` from an older version of hipchat that was still working.
## Technical details
- System: NixOS 16.09pre81657.9445bb2 (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre81657.9445bb2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15013
