From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install Nix on Mac OS X (10.10.5 or 10.11.1) - dyld error
Date: Sat, 31 Oct 2015 22:27:59 +0000
Message-ID: <10765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10765
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

attempting to install `nix` on my Macbook pro (`11,5`) in Mac OS X (v 10.10.5). See error below. Unsure how to proceed. I have all the xcode stuff installed, including command line tools.

```
☭  curl https://nixos.org/nix/install | sh
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1332  100  1332    0     0   4204      0 --:--:-- --:--:-- --:--:--  4201
unpacking Nix binary tarball for x86_64-darwin from `https://nixos.org/releases/nix/nix-1.10/nix-1.10-x86_64-darwin.tar.bz2'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 27.4M  100 27.4M    0     0  3099k      0  0:00:09  0:00:09 --:--:-- 2463k
performing a single-user installation of Nix...
copying Nix to /nix/store........................
initialising Nix database...
installing ‘nix-1.10’
building path(s) ‘/nix/store/bfhj0nrjnfwhph4fxzz12zlsanj5bvrm-user-environment’
dyld: Library not loaded: /usr/lib/libSystem.B.dylib
  Referenced from: /nix/store/kp4f6acmkhslpsy6zc9v2x7jzn9417b5-perl-5.20.1/bin/perl
  Reason: no suitable image found.  Did find:
    /usr/lib/libSystem.B.dylib: stat() failed with errno=1
    /usr/lib/libSystem.B.dylib: stat() failed with errno=1
builder for ‘/nix/store/7q0nhsk3iji0ghpq80gdnv9r7xdji9r4-user-environment.drv’ failed due to signal 5 (Trace/BPT trap: 5)
error: build of ‘/nix/store/7q0nhsk3iji0ghpq80gdnv9r7xdji9r4-user-environment.drv’ failed
nix-binary-tarball-unpack/nix-1.10-x86_64-darwin/install: unable to install Nix into your default profile
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10765
