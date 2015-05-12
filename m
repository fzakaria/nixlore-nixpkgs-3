From: "shen390s" <shen390s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: re-run of nixos-rebuild may be failed if the first run of nixos-rebuild failed
Date: Tue, 12 May 2015 02:35:36 +0000
Message-ID: <7806.c101107375@nixpkgs.nixlore.dev>
In-Reply-To: <7806@nixpkgs.nixlore.dev>
References: <7806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7806#issuecomment-101107375
X-GitHub-Login: shen390s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upgrade to 14.12.658.ccf672c can solve the problem

[root@pc13x:/nix/store]# nixos-rebuild switch --upgrade
downloading Nix expressions from ‘https://nixos.org/releases/nixos/14.12/nixos-14.12.658.ccf672c/nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
unpacking channels...
created 2 symlinks in user environment
building Nix...
building the system configuration...
^Cerror: interrupted by the user

[root@pc13x:/nix/store]# nixos-rebuild switch --upgrade
downloading Nix expressions from ‘https://nixos.org/releases/nixos/14.12/nixos-14.12.658.ccf672c/nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
unpacking channels...
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...

[root@pc13x:/nix/store]# nixos-version 
14.12.658.ccf672c (Caterpillar)
