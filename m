From: "nicorikken" <nicorikken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: loadlocale.c LC_COLLATE error on Fedora 23
Date: Fri, 11 Dec 2015 11:32:29 +0000
Message-ID: <11631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11631
X-GitHub-Login: nicorikken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to install nix on Fedora 23, an error is raised, caused by `loadlocale.c:130`
```
$ curl https://nixos.org/nix/install | sh
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1332  100  1332    0     0   1718      0 --:--:-- --:--:-- --:--:--  1716
unpacking Nix binary tarball for x86_64-linux from `https://nixos.org/releases/nix/nix-1.10/nix-1.10-x86_64-linux.tar.bz2'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 67.0M  100 67.0M    0     0   214k      0  0:05:19  0:05:19 --:--:--  292k
performing a single-user installation of Nix...
copying Nix to /nix/store...........................
initialising Nix database...
creating /home/nico/.nix-profile
ln: loadlocale.c:130: _nl_intern_locale_data: Assertion `cnt < (sizeof (_nl_value_type_LC_COLLATE) / sizeof (_nl_value_type_LC_COLLATE[0]))' failed.
/nix/store/na9pnc5pj9d63xn5z8v4wbc35fm4m9y1-nix-1.10/etc/profile.d/nix.sh: line 35: 17611 Aborted                 (core dumped) /nix/store/p48nbf29nkv54vbvwqfqccwym58zf6bb-coreutils-8.24/bin/ln -s "$_NIX_DEF_LINK" "$NIX_LINK"
```
This is a nearly plain Fedora 23 install in a a VirtualBox VM.

The default locale seems to be in order:
```
$ locale
LANG=en_US.UTF-8
LC_CTYPE="en_US.UTF-8"
LC_NUMERIC="en_US.UTF-8"
LC_TIME="en_US.UTF-8"
LC_COLLATE="en_US.UTF-8"
LC_MONETARY="en_US.UTF-8"
LC_MESSAGES="en_US.UTF-8"
LC_PAPER="en_US.UTF-8"
LC_NAME="en_US.UTF-8"
LC_ADDRESS="en_US.UTF-8"
LC_TELEPHONE="en_US.UTF-8"
LC_MEASUREMENT="en_US.UTF-8"
LC_IDENTIFICATION="en_US.UTF-8"
LC_ALL=
```
All I could find points to GCC version update, but I haven't been able to pinpoint this issue yet.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11631
