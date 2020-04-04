From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvtm doesn't build for aarch64
Date: Sat, 04 Apr 2020 07:59:14 +0000
Message-ID: <83575.c608992570@nixpkgs.nixlore.dev>
In-Reply-To: <83575@nixpkgs.nixlore.dev>
References: <83575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83575#issuecomment-608992570
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar
```bash
[root@aarch64-1:~]# ls -l $(nix-build '<nixpkgs>' -A ncurses.dev)/bin/
total 96
-r-xr-xr-x 2 root root 69312 Dec 31  1969 infocmp
lrwxrwxrwx 3 root root    16 Dec 31  1969 ncurses-config -> ncursesw6-config
-r-xr-xr-x 2 root root  6817 Dec 31  1969 ncursesw6-config
-r-xr-xr-x 2 root root 19456 Dec 31  1969 toe

[root@aarch64-1:~]# ls -l $(nix-build '<nixpkgs>' -A ncurses)/bin/
total 188
lrwxrwxrwx 5 root root     3 Nov 18 08:07 captoinfo -> tic
-r-xr-xr-x 2 root root 14632 Nov 18 08:07 clear
lrwxrwxrwx 5 root root     3 Nov 18 08:07 infotocap -> tic
lrwxrwxrwx 3 root root     4 Nov 18 08:07 reset -> tset
-r-xr-xr-x 2 root root 19176 Nov 18 08:07 tabs
-r-xr-xr-x 2 root root 91704 Nov 18 08:07 tic
-r-xr-xr-x 2 root root 25088 Nov 18 08:07 tput
-r-xr-xr-x 2 root root 29360 Nov 18 08:07 tset

[root@aarch64-1:~]# find $(nix-build '<nixos>' -A ncurses) $(nix-build '<nixos>' -A ncurses.dev) -name 'tic'
/nix/store/1h25s1q29sx9ylpmiz81i573h7vzf8yb-ncurses-6.1-20190112/bin/tic
```
