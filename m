From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: create new service
Date: Wed, 28 Aug 2019 04:34:16 +0000
Message-ID: <51306.rc318388636@nixpkgs.nixlore.dev>
In-Reply-To: <51306.patch.45f6d9411469@nixpkgs.nixlore.dev>
References: <51306@nixpkgs.nixlore.dev> <51306.patch.45f6d9411469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51306#discussion_r318388636
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cockroachdb.nix b/nixos/tests/cockroachdb.nix
> @@ -0,0 +1,126 @@
> [...]
> +      # Bank/TPC-C benchmarks take some memory to complete
> +      virtualisation.memorySize = 1024;
> +
> +      # Install the KVM PTP "Virtualized Clock" driver. This allows a /dev/ptp0
> +      # device to appear as a reference clock, synchronized to the host clock.
> +      # Because CockroachDB *requires* a time-synchronization mechanism for
> +      # the system time in a cluster scenario, this is necessary to work.
> +      boot.kernelModules = [ "ptp_kvm" ];

`ptp_kvm` is normally only going to be available in a virtualized environment (and even then, not always; for example, EC2 machines that aren't bare metal are not capable of running VMs with this driver.)
