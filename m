From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03 user $PATH doesn't have /run/wrappers/bin, sudo fails
Date: Tue, 04 Apr 2017 14:00:38 +0000
Message-ID: <24209.c291508945@nixpkgs.nixlore.dev>
In-Reply-To: <24209@nixpkgs.nixlore.dev>
References: <24209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24209#issuecomment-291508945
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still doesn't work for me:
```
# ollie at nixos-desktop in ~ [14:59:47]
→ nixos-version                                                                                                                                                                                                                              ~
17.03.889.9626bc7db7 (Gorilla)

# ollie at nixos-desktop in ~ [15:00:08]
→ ls -l /run/booted-system                                                                                                                                                                                                                   ~
lrwxrwxrwx 1 root root 91 Apr  4 14:55 /run/booted-system -> /nix/store/kq0mlmgh939li6l5jhicj1xjhky2b7kr-nixos-system-nixos-desktop-17.03.889.9626bc7db7

# ollie at nixos-desktop in ~ [15:00:13]
→ ls -l /run/current-system                                                                                                                                                                                                                  ~
lrwxrwxrwx 1 root root 91 Apr  4 14:59 /run/current-system -> /nix/store/9avb0phhk79zg865b1g5wml81y7ihl91-nixos-system-nixos-desktop-17.03.889.9626bc7db7

# ollie at nixos-desktop in ~ [15:00:14]
→ sudo                                                                                                                                                                                                                                       ~
sudo: /run/current-system/sw/bin/sudo must be owned by uid 0 and have the setuid bit set

# ollie at nixos-desktop in ~ [15:00:16]
→ /run/wrappers/bin/sudo                                                                                                                                                                                                                     ~
usage: sudo -h | -K | -k | -V
usage: sudo -v [-AknS] [-g group] [-h host] [-p prompt] [-u user]
usage: sudo -l [-AknS] [-g group] [-h host] [-p prompt] [-U user] [-u user] [command]
usage: sudo [-AbEHknPS] [-C num] [-g group] [-h host] [-p prompt] [-u user] [VAR=value] [-i|-s] [<command>]
usage: sudo -e [-AknS] [-C num] [-g group] [-h host] [-p prompt] [-u user] file ...
```
