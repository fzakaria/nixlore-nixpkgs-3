From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Expose nixos-tools (nixos-{generate-config, install, option, rebuild}) into nixpkgs
Date: Tue, 09 Aug 2016 18:14:46 +0000
Message-ID: <17616.c238641694@nixpkgs.nixlore.dev>
In-Reply-To: <17616@nixpkgs.nixlore.dev>
References: <17616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17616#issuecomment-238641694
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz That will cause `nix-env -qa` to evaluate a NixOS system configuration, which probably adds some significant overhead.

Another issue is that the nixos-\* tools were not written with the intent to be portable to other Linux distributions. I don't really look forward to having to support arbitrary other systems. 

If the goal is to support installing from inside another distribution, a better approach might be to use the system tarball (see `modules/installer/cd-dvd/system-tarball.nix`), which could be extended with some script to easily chroot into the tarball. So installation would be something like:

```
$ curl http://.../nixos.tar.xz | tar xf -
$ nixos-*/enter-chroot
[root@...]# ls /
/nix /mnt /proc ...
[root@...]# nixos-generate-config
[root@...]# nixos-install
```
