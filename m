From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Merge pure-darwin stdenv
Date: Fri, 26 Jun 2015 23:20:06 +0000
Message-ID: <8363.c115915596@nixpkgs.nixlore.dev>
In-Reply-To: <8363@nixpkgs.nixlore.dev>
References: <8363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8363#issuecomment-115915596
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, trying to install Nix via `curl https://nixos.org/nix/install | sh` with the sandbox enabled gives me (clipboard screwed up the unicode chars for some reason):

```
λ curl https://nixos.org/nix/install | sh  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1330  100  1330    0     0   1148      0  0:00:01  0:00:01 --:--:--  1148
unpacking Nix binary tarball for x86_64-darwin from `https://nixos.org/releases/nix/nix-1.9/nix-1.9-x86_64-darwin.tar.bz2'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 27.0M  100 27.0M    0     0  1656k      0  0:00:16  0:00:16 --:--:-- 1956k
performing a single-user installation of Nix...
directory /nix does not exist; creating it by running ‚ÄòÄô using sudo
copying Nix to /nix/store........................
initialising Nix database...
installing ‚Äònix-1.9‚Äô
building path(s) ‚Äò/nix/store/vrswifqmvq4cz98vcgy8lq87i4077ss9-user-environment‚Äô
dyld: Library not loaded: /usr/lib/libSystem.B.dylib
  Referenced from: /nix/store/kp4f6acmkhslpsy6zc9v2x7jzn9417b5-perl-5.20.1/bin/perl
  Reason: no suitable image found.  Did find:
        /usr/lib/libSystem.B.dylib: stat() failed with errno=1
        /usr/lib/libSystem.B.dylib: stat() failed with errno=1
builder for ‚Äò/nix/store/53f40bvk9mzfbhczvbrg8jyknjaax0i9-user-environment.drv‚Äô failed due to signal 5 (Trace/BPT trap: 5)
error: build of ‚Äò/nix/store/53f40bvk9mzfbhczvbrg8jyknjaax0i9-user-environment.drv‚Äô failed
nix-binary-tarball-unpack/nix-1.9-x86_64-darwin/install: unable to install Nix into your default profile
```
