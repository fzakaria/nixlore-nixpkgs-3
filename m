From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zathura doesn't build if synctexSupport is set
Date: Mon, 29 Jul 2019 11:27:50 +0000
Message-ID: <65553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65553
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build zathura on unstable, I get:
```
Did not find CMake 'cmake'
Found CMake: NO
Dependency synctex found: NO (tried pkgconfig)

meson.build:72:0: ERROR: Dependency "synctex" not found, tried pkgconfig
```

**Additional context**
I can't really see what might have changed recently (I think it started happening about 2 weeks ago....) for it to no longer find synctex. The texlive package is being included as a build input, which should have synctex

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.3, NixOS, 19.09.git.ddbf83c58f8 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03pre153097.06df7c9a332"`
 - nixpkgs: `/home/rembo10/code/nixpkgs/run`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65553
