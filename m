From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Sat, 10 Oct 2026 14:28:17 +0000
Message-ID: <572500.rc4237935932@nixpkgs.nixlore.dev>
In-Reply-To: <572500.patch.609019ea6457@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev> <572500.patch.609019ea6457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#discussion_r4237935932
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010142817.AMhhY0A6N2fbnXh2SXoW_RVPJ9K8M0Azya-tvLqU6Vw@z>

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -28,42 +29,58 @@ let
> [...]
> -    "DEFAULT_HYPERVISOR=qemu"
> -    "HYPERVISORS=qemu"
> +    "BINDIR=${placeholder "out"}/bin"
> +    "HYPERVISOR=qemu"
> +    "LIBC=gnu"
>      "QEMUPATH=${qemu_kvm}/bin/${qemuSystemBinary}"
> +    # OpenVMM is an Azure specific integration pulling in extra dependencies
> +    "USE_OPENVMM=false"

Why `USE_OPENVMM=false`: the main reason is that the `openvmm` package in nixpkgs is very out of date (`0-unstable-2025-03-13`), so it can't be used with the OpenVMM runtime-rs integration in 4.2.0.

Upstream enables the `openvmm` feature by default on x86_64/aarch64. It adds the Azure-specific `configuration-openvmm-azure-runtime-rs.toml` config and hypervisor backend, which expects the Azure guest image. Nothing in this package wires that up, and I haven't tested it, so shipping it would install a config that can't work out of the box. The previous Go-based package didn't offer it either, so this keeps feature parity.

It can be enabled in a follow-up once `openvmm` is updated (drop this flag, point `OPENVMMPATH` at `pkgs.openvmm`, and add the matching guest image). The build is validated without it on x86_64-linux and aarch64-linux.
