From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Mon, 07 Aug 2017 15:02:51 +0000
Message-ID: <27657.c320688878@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-320688878
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin This is a bug in `ld-wrapper.sh`: direct references to libraries with names that do not match `lib*.so`, such as in `ld … /nix/store/…-qtbase-5.9.1/libQt5Widgets.so.5.9.1`, do not affect `rpath`. Here is a possible patch:
```
-        for path in "$dir"/lib*.so; do
+        for path in "$dir"/*.so*; do
```
Should it go to `staging` or to `master`?
