From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MinGW-W64 cross-compilation bug roundup
Date: Tue, 18 Apr 2017 06:44:52 +0000
Message-ID: <24984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24984
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm going to use this issue as a dumping ground for any bugs I find while fixing stuff related to the MinGW-W64 cross-compilation feature of nixpkgs.

### Bugs

- [x] #24985 `mingw-w64` should be upgraded to the latest version ~~5.0.2~~ 5.0.3
  - I am currently working on a pull request for this. @angerman did this...somewhere.
- [ ] `coreutils` build is broken because `attr` needs `sys/resource.h`.
  - Since it doesn't make sense to cross-build `attr` for Windows (it's only needed for displaying extended file attributes in `ls`), we should just set `attr = null` when building with MinGW-W64.
  - I tried building `(coreutils.override { attr = null; })` in vanilla (non-cross) nixpkgs and it worked, so `attr` really is an optional dependency here.
  - Cross-building `coreutils` for `Windows` is not particularly useful anyway, but since I've already figured out a fix for it I thought I should write it down _somewhere_, in case someone really does need it to build.
- [ ] `libsigsegv` fails to build with the following error:
  ```
  handler-win32.c:218:43: error: 'struct _CONTEXT' has no member named 'Esp'
  handler-win32.c:220:43: error: 'struct _CONTEXT' has no member named 'Eip'
  ```
- [x] Get `std::future` working. See https://github.com/NixOS/nixpkgs/issues/24984#issuecomment-294866345
### Other notes

If you currently use the MinGW-W64 cross-compilation support in nixpkgs, please let me know if there are any specific packages I should try to keep working.

cc @DavidEGrayson 
cc @cleverca22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24984
