From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: create new service
Date: Wed, 28 Aug 2019 04:35:53 +0000
Message-ID: <51306.rc318388891@nixpkgs.nixlore.dev>
In-Reply-To: <51306.patch.45f6d9411469@nixpkgs.nixlore.dev>
References: <51306@nixpkgs.nixlore.dev> <51306.patch.45f6d9411469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51306#discussion_r318388891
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

To be clear, this test isn't enabled precisely *because* of this limitation. Once #51338 lands, I believe it should be possible to do away with it by making a more robust test that instead launches an NTP server for CRDB nodes to sync with: see https://github.com/NixOS/nixpkgs/pull/51338/commits/5e92ca5df4073d1633b9b62fd2c4ba295d827200
