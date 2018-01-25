From: "Llammissar" <Llammissar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing nix fails with perl local::lib
Date: Thu, 25 Jan 2018 13:09:25 +0000
Message-ID: <34251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34251
X-GitHub-Login: Llammissar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This is something I probably should have paid closer attention to when I was installing Nix, but I'll report it as I understand it for now.  The short of it is the install process looks like it tries to use its own perl tree, but doesn't sufficiently protect itself against injections into the system's `@INC`, leading to bizarre-looking failures.

### Steps to reproduce
1. Use local::lib for storing perl modules.  Example line from my ~/.profile:
`eval $(perl -I/opt/cas/lib/perl5 -Mlocal::lib=/opt/cas)`
2. Try to install nix per the instructions on the web:
```
[0s] jwe29@jwe29-desktop ~/nix $ curl https://nixos.org/nix/install | sh
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2471  100  2471    0     0   4751      0 --:--:-- --:--:-- --:--:--  4761
downloading Nix 1.11.16 binary tarball for x86_64-linux from 'https://nixos.org/releases/nix/nix-1.11.16/nix-1.11.16-x86_64-linux.tar.bz2' to '/tmp/nix-binary-tarball-u
npack.Vmg9zDIPPS'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 28.6M  100 28.6M    0     0  3082k      0  0:00:09  0:00:09 --:--:-- 2580k
performing a single-user installation of Nix...
directory /nix does not exist; creating it by running ‘mkdir -m 0755 /nix && chown jwe29 /nix’ using sudo
copying Nix to /nix/store.................................
initialising Nix database...
creating /home/jwe29/.nix-profile
installing ‘nix-1.11.16’
building path(s) ‘/nix/store/y1486f96a93z3l0qj7b1q324az3vvfch-user-environment’
created 6 symlinks in user environment
/nix/store/hlx4viisc6a6b003r9ik0viaa62hdl1y-perl-5.24.3/bin/perl: symbol lookup error: /opt/cas/lib/perl5/x86_64-linux-thread-multi/auto/Cwd/Cwd.so: undefined symbol: P
erl_Istack_sp_ptr
/nix/store/hlx4viisc6a6b003r9ik0viaa62hdl1y-perl-5.24.3/bin/perl: symbol lookup error: /opt/cas/lib/perl5/x86_64-linux-thread-multi/auto/Cwd/Cwd.so: undefined symbol: P
erl_Istack_sp_ptr
[15s] jwe29@jwe29-desktop ~/nix $
```
So what we see here is perl trying to use a different version's modules and choking on it.

I removed the line in 1. from my .profile, started a new _login shell_, and the install went off without a hitch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34251
