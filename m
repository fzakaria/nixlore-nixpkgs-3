From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Regression_in_autofs:_cannot_open_mount_module_nfs_(/nix/st?= =?utf-8?q?ore/=E2=80=A6-autofs-5.1.3/lib/autofs/mount=5Fnfs.so:_undefined?= =?utf-8?q?_symbol:_xdr=5Fexports)?=
Date: Tue, 31 Oct 2017 14:11:59 +0000
Message-ID: <28282.c340774320@nixpkgs.nixlore.dev>
In-Reply-To: <28282@nixpkgs.nixlore.dev>
References: <28282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28282#issuecomment-340774320
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It must be caused by the introduction of the `STRIP=strip` environment variable, which is used in `Makefile.rules`:

```make
ifdef DONTSTRIP
STRIP     ?= :
else
STRIP     ?= strip --strip-debug
endif
```

This issue is similar to https://github.com/NixOS/nixpkgs/commit/7d010ab5f4ae6f69339139165719bf071295536b
