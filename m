From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 0.13.0 -> 0.14.0
Date: Wed, 18 Oct 2017 02:06:58 +0000
Message-ID: <30493.c337439145@nixpkgs.nixlore.dev>
In-Reply-To: <30493@nixpkgs.nixlore.dev>
References: <30493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30493#issuecomment-337439145
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using `programs.sway.enable = true;` I get a segfault as well, but if I just put sway and xwayland in `environment.systemPackages` it works fine for me. Here's the configuration.nix I used: https://gist.github.com/anonymous/6fab3b96d18cf6c808fafc5d0eeb05a5. Command to install was `sudo nixos-rebuild switch -I nixpkgs=/home/sam/nixpkgs`

proof of newer version of sway running:

```
sam      28275  1.0  1.5 252592 62856 tty1     S+   21:58   0:03 /run/current-system/sw/bin/sway                                                   
sam      28277  0.0  0.0 177456  1232 tty1     S+   21:58   0:00 /run/current-system/sw/bin/sway                                                   
sam      28279  0.0  0.5 150456 22384 tty1     S+   21:58   0:00 swaybg 0 /nix/store/r4g9pwhs6biyfsyaxxa2vnwbhlfwi8a0-sway-0.14.0/share/sway/Sway_Wallpaper_Blue_1920x1080.png fill
$ ls -hal `which sway`                                                                                                                             
lrwxrwxrwx 1 root root 64 Dec 31  1969 /run/current-system/sw/bin/sway -> /nix/store/r4g9pwhs6biyfsyaxxa2vnwbhlfwi8a0-sway-0.14.0/bin/sway         
```
