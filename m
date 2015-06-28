From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mbedtls: Fix build on staging
Date: Sun, 28 Jun 2015 10:34:45 +0000
Message-ID: <8540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8540
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'rm libmbedtls.so.8' in postInstall is failing since the .so version is
now 9, which breaks the build due to #7524. Conveniently it looks like
the whole postInstall script can be dropped, as installPhase seems to be
already doing the right thing:

```
-r--r--r-- 1 root nixbld 792448 Jan  1  1970 libmbedtls.a
lrwxrwxrwx 1 root nixbld     15 Jan  1  1970 libmbedtls.so -> libmbedtls.so.9
-r-xr-xr-x 1 root nixbld 623571 Jan  1  1970 libmbedtls.so.9
lrwxrwxrwx 1 root nixbld     12 Jan  1  1970 libpolarssl.a -> libmbedtls.a
lrwxrwxrwx 1 root nixbld     13 Jan  1  1970 libpolarssl.so -> libmbedtls.so
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8540
base-commit: 32d618b2cafe780a3860428d9d882c771bccae8e
