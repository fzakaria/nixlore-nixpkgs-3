From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add lib.kernel
Date: Tue, 01 Oct 2019 10:21:25 +0000
Message-ID: <70157.c536971936@nixpkgs.nixlore.dev>
In-Reply-To: <70157@nixpkgs.nixlore.dev>
References: <70157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70157#issuecomment-536971936
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, the kernel configuration is not a package-specific operation (rather platform/linux specific). There is already a library to configure the kernel that is used across nixpkgs:
`system.requiredKernelConfig = with config.lib.kernelConfig; [`
except it doesn't do anything sensible (the checks are just for show since we don't check the resultiung kenel config anyway).
My approach just moves the library from `config.lib` to `lib` with the goal of being more powerful:
- really check the kernel requirements
- allow packages to specify dependencies withotu the need to configure modules (some packages simply can't run without some kernel configuration, no need to add a module for that).

I deal with many types of kernels: out-of-tree kernels, computer-specific configurations, different versions as well as different testing setups (openvswitch/mininet/nixops-libvirtd with virtio  reuquirements), builtin modules in order not to have to build an initramfs.

This is my single biggest complaint about nixos, it's all about reproducibility/dependency management, yet when it comes to the kernel we are not allowed to specify/check dependencies. It doesn't have to be like that. It's reasonibly easy to implement and can be opt-in if there are concerns.
