From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: nixos/kubernetes: Fix tests on Hydra and OfBorg
Date: Sat, 17 Mar 2018 04:38:34 +0000
Message-ID: <37199.c373893902@nixpkgs.nixlore.dev>
In-Reply-To: <37199@nixpkgs.nixlore.dev>
References: <37199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37199#issuecomment-373893902
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be the culprit:

```nix
      # Allways include cni plugins
      services.kubernetes.kubelet.cni.packages = [pkgs.cni];
```

should be

```nix
      # Allways include cni plugins
      services.kubernetes.kubelet.cni.packages = [pkgs.cni.plugins];
```

The `cni` package has all of the plugins installed in the `plugins` output.

**EDIT:** That was actually fine before -- I didn't catch the `.plugins` in `ln -fs ${package.plugins}/* /opt/cni/bin`.

However, that's not sufficient. Let's look at that output:

```
$ tree /nix/store/z04pzvaffrzbv0cgw9fcrhvaqx1q6zr0-cni-0.6.0-plugins
/nix/store/z04pzvaffrzbv0cgw9fcrhvaqx1q6zr0-cni-0.6.0-plugins
└── noop
```

`noop` is the only plugin in the `cni` source tree as of version 0.6.0. If we go back before https://github.com/NixOS/nixpkgs/commit/0d961f02d234e3af3e376533b56dc4a4671d79aa, we'll see:

```
$ tree /nix/store/jrv5bf6ls95j5mzzw54i536a3ilf4lm0-cni-0.5.2-plugins
/nix/store/jrv5bf6ls95j5mzzw54i536a3ilf4lm0-cni-0.5.2-plugins
├── bridge
├── dhcp
├── flannel
├── host-local
├── ipvlan
├── loopback
├── macvlan
├── noop
├── ptp
└── tuning
```

So we can revert that commit, or (preferably, IMO) add a new package for the reference plugins (and we probably should remove the `plugins` output from `cni`).
