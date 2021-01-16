From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS don't use CPUs full potential
Date: Sat, 16 Jan 2021 10:41:11 +0000
Message-ID: <67113.c761542045@nixpkgs.nixlore.dev>
In-Reply-To: <67113@nixpkgs.nixlore.dev>
References: <67113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67113#issuecomment-761542045
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still reproducible. My plan is to try different kernels and see if it happens there too.

Reproducible with:

- NixOS 20.09.2497.4a75ca4a4e7 with linuxPackages_latest (5.9.16)
- NixOS 21.03.git.d42e2cc24e8 with linuxPackages_testing_bcachefs (5.9.0)
- NixOS 20.09.2624.1eff582e7ea with linuxPackages_zen (5.8.7-zen1)
- NixOS 20.09.2624.1eff582e7ea with linuxPackages_5_9 (5.9.16)
- NixOS 20.09.2624.1eff582e7ea with linuxPackages_5_8 (5.8.18)
- NixOS 20.09.2624.1eff582e7ea with linuxPackages_4_19 (4.19.167)
- NixOS 20.09.2624.1eff582e7ea with linuxPackages_4_14 (4.14.215)
- NixOS 20.09.2624.1eff582e7ea with linuxPackages_4_9 (4.9.251)

(linuxPackages-libre don't work at all https://github.com/NixOS/nixpkgs/issues/109577)

Some references:

- https://www.kernel.org/doc/html/v5.9/admin-guide/pm/intel_pstate.html#intel-pstate-vs-acpi-cpufreq
- https://www.reddit.com/r/linux/comments/ihdozd/linux_kernel_58_defaults_to_passive_mode_for/
