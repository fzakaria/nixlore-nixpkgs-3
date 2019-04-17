From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grilo-plugins fails to build
Date: Wed, 17 Apr 2019 20:00:21 +0000
Message-ID: <59792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59792
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`grilo-plugins` fails to build due to missing `libgdata` headers.

Apparently this is a regression caused by c2de086b17379492bae278f62911f4fc83a782db

Interestingly,

```meson
libgdata_dep = dependency('libgdata', version: '>= 0.9.1', required: false)
libsoup_dep = dependency('libsoup-2.4', required: false)
warning('libsoup: @0@, libgdata @1@'.format(libsoup_dep.found(), libgdata_dep.found()))
```

prints `WARNING: libsoup: false, libgdata true`, even though `libsoup` is in `Requires`.

which is incongruous with the way `pkg-config` sees the package:

```ShellSession
pkg-config --cflags libgdata
Package libsoup-2.4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libsoup-2.4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libsoup-2.4', required by 'libgdata', not found
```

_Originally posted by @jtojnar in https://github.com/NixOS/nixpkgs/pull/59765#issuecomment-484220957_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59792
