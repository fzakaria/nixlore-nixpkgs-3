From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command-not-found requirements aren't documented
Date: Thu, 17 Mar 2016 02:38:50 +0000
Message-ID: <12044.c197663597@nixpkgs.nixlore.dev>
In-Reply-To: <12044@nixpkgs.nixlore.dev>
References: <12044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12044#issuecomment-197663597
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `nix-channel` stopped creating `programs.sqlite` a couple generations ago:

```
$ find -L /nix/var/nix/profiles/per-user -name "programs.sqlite"
/nix/var/nix/profiles/per-user/root/channels-4-link/nixos/programs.sqlite
/nix/var/nix/profiles/per-user/root/channels-5-link/nixos/programs.sqlite
/nix/var/nix/profiles/per-user/root/channels-6-link/nixos/programs.sqlite
find: File system loop detected; `/nix/var/nix/profiles/per-user/root/channels-7-link/nixos/nixpkgs' is part of the same file system loop as `/nix/var/nix/profiles/per-user/root/channels-7-link/nixos'.
/nix/var/nix/profiles/per-user/root/channels-7-link/nixos/programs.sqlite
find: File system loop detected; `/nix/var/nix/profiles/per-user/root/channels-13-link/nixos/nixpkgs' is part of the same file system loop as `/nix/var/nix/profiles/per-user/root/channels-13-link/nixos'.
/nix/var/nix/profiles/per-user/root/channels-13-link/nixos/programs.sqlite
find: File system loop detected; `/nix/var/nix/profiles/per-user/root/channels-14-link/nixos/nixpkgs' is part of the same file system loop as `/nix/var/nix/profiles/per-user/root/channels-14-link/nixos'.
/nix/var/nix/profiles/per-user/root/channels-14-link/nixos/programs.sqlite
find: File system loop detected; `/nix/var/nix/profiles/per-user/root/channels-15-link/nixos/nixpkgs' is part of the same file system loop as `/nix/var/nix/profiles/per-user/root/channels-15-link/nixos'.
/nix/var/nix/profiles/per-user/root/channels-15-link/nixos/programs.sqlite
find: File system loop detected; `/nix/var/nix/profiles/per-user/root/channels-16-link/nixos/nixpkgs' is part of the same file system loop as `/nix/var/nix/profiles/per-user/root/channels-16-link/nixos'.
/nix/var/nix/profiles/per-user/root/channels-16-link/nixos/programs.sqlite
find: File system loop detected; `/nix/var/nix/profiles/per-user/root/channels-17-link/nixos/nixpkgs' is part of the same file system loop as `/nix/var/nix/profiles/per-user/root/channels-17-link/nixos'.
/nix/var/nix/profiles/per-user/root/channels-17-link/nixos/programs.sqlite
find: File system loop detected; `/nix/var/nix/profiles/per-user/root/channels-18-link/nixos/nixpkgs' is part of the same file system loop as `/nix/var/nix/profiles/per-user/root/channels-18-link/nixos'.
/nix/var/nix/profiles/per-user/root/channels-18-link/nixos/programs.sqlite
find: File system loop detected; `/nix/var/nix/profiles/per-user/root/channels-19-link/nixos/nixpkgs' is part of the same file system loop as `/nix/var/nix/profiles/per-user/root/channels-19-link/nixos'.
find: File system loop detected; `/nix/var/nix/profiles/per-user/root/channels-20-link/nixos/nixpkgs' is part of the same file system loop as `/nix/var/nix/profiles/per-user/root/channels-20-link/nixos'.
find: File system loop detected; `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs' is part of the same file system loop as `/nix/var/nix/profiles/per-user/root/channels/nixos'.

$ ls /nix/var/nix/profiles/per-user/root/
channels          channels-11-link  channels-13-link  channels-15-link  channels-17-link  channels-19-link  channels-20-link  channels-3-link  channels-5-link  channels-7-link  channels-9-link
channels-10-link  channels-12-link  channels-14-link  channels-16-link  channels-18-link  channels-1-link   channels-2-link   channels-4-link  channels-6-link  channels-8-link
```

It's missing in my generation 19 and 20.
