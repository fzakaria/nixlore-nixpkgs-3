From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: add Rewind VM as a test driver
Date: Thu, 24 Dec 2026 15:01:43 +0000
Message-ID: <606353.rc5047536041@nixpkgs.nixlore.dev>
In-Reply-To: <606353.patch.a8777d734a64@nixpkgs.nixlore.dev>
References: <606353@nixpkgs.nixlore.dev> <606353.patch.a8777d734a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606353#discussion_r5047536041
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224150143.RgnybwaKrguJ1Nh-jln4CW8PZL6qIxHzN97W_zZgNQQ@z>

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -196,6 +196,39 @@ Use the Nix option
> [...]
> +The [`containers`](#test-opt-containers) of the test run in the VM.
> +The machine runs Rewind VM's kernel, which does not support `boot.kernelPackages` or `boot.kernelModules`.
> +The VM has one vCPU, and a thread gives it up only when the thread makes a system call that Rewind VM sees. Programs that spin while they await other threads hang the test.
> +The VM has no network device: each interface of the machine is a veth, connected to the bridge of its VLAN, where the containers connect too. The machine and the containers reach each other at their addresses, as nodes do.
> +
> +Run results differ by CPU vendor, so the vendor is part of the test derivation. To set the vendor and seed in the test, use [`rewind.vm.cpuVendor`](#test-opt-rewind.vm.cpuVendor) and `rewind.vm.seed`.
> +Rewind VM tests need system features `kvm` and `rewind-<vendor>`, where `<vendor>` is the CPU vendor.
> +On a NixOS builder, add the feature for its CPU, for example with `nix.settings.extra-system-features = [ "rewind-intel" ];`.

Am I getting it right that you need a running rewind on the host? In that case linking the setup docs might be useful.
