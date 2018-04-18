From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix install script errors on high sierra 10.13.4 (17E199)
Date: Wed, 18 Apr 2018 17:08:37 +0000
Message-ID: <39115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39115
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I can file this in https://github.com/NixOS/nix if more appropriate.
A recent high sierra update clobbered my nix install. I think this could be because it reset the system shell configurations. So I went to reinstall nix following the websites instruction.
The installation failed at the following step:
```
---- sudo execution ------------------------------------------------------------
I am executing:

    $ sudo HOME=/var/root /nix/store/xmi4fylvx4qc79ji9v5q3zfy9vfdy4sv-nix-2.0/bin/nix-env -i /nix/store/d2ayiz3l18l06w67jmc4lgz8b0v1dls4-nss-cacert-3.34.1

to installing a bootstrapping SSL certificate just for Nix in to the default Profile

installing 'nss-cacert-3.34.1'
building '/nix/store/prp85yg27iy3xp7yrlnijzajwinmwhal-user-environment.drv'...
created 9 symlinks in user environment

---- sudo execution ------------------------------------------------------------
I am executing:

    $ sudo HOME=/var/root NIX_SSL_CERT_FILE=/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt /nix/store/xmi4fylvx4qc79ji9v5q3zfy9vfdy4sv-nix-2.0/bin/nix-channel --update nixpkgs

to update the default channel in the default profile

unpacking channels...
dyld: Library not loaded: /nix/store/mzn9nskhyf6nn5nacwp851418x3b1z57-Libsystem-osx-10.11.6/lib/system/libsystem_c.dylib
  Referenced from: /nix/store/mzn9nskhyf6nn5nacwp851418x3b1z57-Libsystem-osx-10.11.6/lib/libSystem.B.dylib
  Reason: no suitable image found.  Did find:
        /nix/store/mzn9nskhyf6nn5nacwp851418x3b1z57-Libsystem-osx-10.11.6/lib/system/libsystem_c.dylib: open() failed with errno=4
        /nix/store/mzn9nskhyf6nn5nacwp851418x3b1z57-Libsystem-osx-10.11.6/lib/system/libsystem_c.dylib: stat() failed with errno=1
        /nix/store/mzn9nskhyf6nn5nacwp851418x3b1z57-Libsystem-osx-10.11.6/lib/system/libsystem_c.dylib: open() failed with errno=4
/nix/store/sgcz3d63ps5z3q80b4df8rjihvc1aawg-unpack-channel.sh: line 14: 45666 Abort trap: 6           mv * $out/$channelName
builder for '/nix/store/g8275jr7p7afq9j31g4h8s1h9743gzz7-nixpkgs-18.09pre137305.d91caac6c3e.drv' failed with exit code 134
error: build of '/nix/store/g8275jr7p7afq9j31g4h8s1h9743gzz7-nixpkgs-18.09pre137305.d91caac6c3e.drv' failed
error: program '/nix/store/xmi4fylvx4qc79ji9v5q3zfy9vfdy4sv-nix-2.0/bin/nix-env' failed with exit code 100
/var/folders/_3/wvs7d91d2ss55__qs6y6cbr80000gp/T/nix-binary-tarball-unpack.XXXXXXXXXX.UQyoILT4/unpack/nix-2.0-x86_64-darwin/install-darwin-multi-user: line 241: /bin/rm: Permission denied
/dev/fd/63: line 16: /bin/rm: Permission denied
bash-3.2$ nix-symlink-hook: error retrieving current directory: getcwd: cannot access parent directories: Permission denied
```
### Steps to reproduce
1. have an existing nix install on macOS
1. follow the remove installation steps
1. run the nix install script `bash <(curl https://nixos.org/nix/install)`

## Technical details
nix is uninstalled atm so don't have nix-info stuff.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39115
