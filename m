From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc 3.x broken by glibc update
Date: Mon, 11 Mar 2013 10:57:52 +0000
Message-ID: <369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both gcc 3.3.6 and 3.4.6 fail to compile after the recent glibc update:

```
../../gcc-3.4.6/gcc/unwind-dw2.c: In function `uw_frame_state_for':
../../gcc-3.4.6/gcc/unwind-dw2.c:1031: error: field `info' has incomplete type
```

Building gcc 3.3.6 is important, because it provides the ancient `libstdc++.so.5` library that some software still needs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369
