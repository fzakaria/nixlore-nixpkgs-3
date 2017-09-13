From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC/RDY] kernelmptcp: 0.91.3 -> 0.92.1
Date: Wed, 13 Sep 2017 08:39:16 +0000
Message-ID: <29226.c329099033@nixpkgs.nixlore.dev>
In-Reply-To: <29226@nixpkgs.nixlore.dev>
References: <29226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29226#issuecomment-329099033
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Part 1 does not seem too dramatic. It is mostly a failure to detect elf files that leads patchelf to fail verbosely in https://github.com/NixOS/nixpkgs/blob/e3b562e0e2012155e635a3122b3f0046700c8c47/pkgs/build-support/setup-hooks/audit-tmpdir.sh#L22-L23.

And yes, you need `boot.kernelPackages = pkgs.linuxPackages_mptcp;`, `boot.kernelPackages` requires the attribute set that describes the kernel plus its packages/modules, not the raw kernel (as it name suggests ;)

Does it work for you now ?
