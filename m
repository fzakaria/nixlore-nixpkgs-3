From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix binutils on darwin when cross compiling
Date: Tue, 10 Sep 2019 03:33:35 +0000
Message-ID: <68399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68399
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can not compile binutils on darwin when cross compiling,
as compiling `gold` results in a compilation error like the following:
```
gold-threads.cc:288:13: error: expected expression
    : once_(PTHREAD_ONCE_INIT)
            ^
/usr/include/pthread.h:210:27: note: expanded from macro 'PTHREAD_ONCE_INIT'
#define PTHREAD_ONCE_INIT {_PTHREAD_ONCE_SIG_init, {0}}
```

This change adds `CXXFLAGS="-std=c++11 -Wno-c++11-narrowing"` when
cross compiling binutils on darwin to silence the error. For reference see
the upstream bug report at https://sourceware.org/bugzilla/show_bug.cgi?id=23424

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68399
base-commit: 0256080d11b53acef115d7547ad3e33e7a879e10
