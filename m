From: "manueljacob" <manueljacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to replace musl used as GCC as libc by overlay
Date: Sat, 19 May 2018 17:28:33 +0000
Message-ID: <40779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40779
X-GitHub-Login: manueljacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My goal is to build a package which is linked against a custom version of musl. I'm using this nix expression:
```
(import <nixpkgs> {
  crossSystem = (import <nixpkgs/lib>).systems.examples.musl64;
  overlays = [(self: super: {
    musl = self.stdenv.mkDerivation {
      name = "musl";
      src = builtins.fetchGit {
        url = "git://git.musl-libc.org/musl/";
        ref = "v1.1.18";
      };
      dontDisableStatic = true;
    };
  })];
}).pkgs
```
However, when building the "hello" package from this, it still links to the standard musl:
```
% ldd /nix/store/qs9lyvjdk9cmdimzbxbnkbj0kbrvw61d-hello-2.10-x86_64-unknown-linux-musl/bin/hello 
	linux-vdso.so.1 (0x00007ffd0c7e3000)
	libc.so => /nix/store/k23gcrzg18yyspkk9dflrgn6h9j1chbs-musl-1.1.19-x86_64-unknown-linux-musl/lib/libc.so (0x00007f16284bd000)
```
I'm not sure whether this should work as I expected. If not, please close this issue and give me a pointer what to do instead.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.9-1-ARCH, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/home/manu/vcs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40779
