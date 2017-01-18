From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add frakti to run kubernetes pods in KVM
Date: Wed, 18 Jan 2017 10:54:12 +0000
Message-ID: <21966.c273445070@nixpkgs.nixlore.dev>
In-Reply-To: <21966@nixpkgs.nixlore.dev>
References: <21966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21966#issuecomment-273445070
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this moment, I'm not able to build `hyperd`, and have no clue how to fix this.
It tries to build (part of?) docker and fails with the following error message:

```
...
github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
# github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
go/src/github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs/btrfs.go:164: args.name undefined (type C.struct_btrfs_ioctl_vol_args_v2 has no field or method name)
github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
# github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
go/src/github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs/btrfs.go:164: args.name undefined (type C.struct_btrfs_ioctl_vol_args_v2 has no field or method name)
github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
# github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
go/src/github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs/btrfs.go:164: args.name undefined (type C.struct_btrfs_ioctl_vol_args_v2 has no field or method name)
github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
# github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
go/src/github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs/btrfs.go:164: args.name undefined (type C.struct_btrfs_ioctl_vol_args_v2 has no field or method name)
github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
# github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
go/src/github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs/btrfs.go:164: args.name undefined (type C.struct_btrfs_ioctl_vol_args_v2 has no field or method name)
github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
# github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
go/src/github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs/btrfs.go:164: args.name undefined (type C.struct_btrfs_ioctl_vol_args_v2 has no field or method name)
github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
# github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
go/src/github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs/btrfs.go:164: args.name undefined (type C.struct_btrfs_ioctl_vol_args_v2 has no field or method name)
github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
# github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs
go/src/github.com/hyperhq/hyperd/vendor/github.com/docker/docker/daemon/graphdriver/btrfs/btrfs.go:164: args.name undefined (type C.struct_btrfs_ioctl_vol_args_v2 has no field or method name)
builder for ‘/nix/store/z7sw93xk8azwxaazrq3b8pjjnp31nypm-hyperd-20170117-0195fad.drv’ failed with exit code 11
error: build of ‘/nix/store/z7sw93xk8azwxaazrq3b8pjjnp31nypm-hyperd-20170117-0195fad.drv’ failed
```

/cc @offlinehacker @tailhook (since you're the maintainers of Docker). Do you know what's going wrong here?
