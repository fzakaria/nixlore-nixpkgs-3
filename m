From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Wed, 14 Oct 2026 04:26:37 +0000
Message-ID: <570177.c6160878487@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#issuecomment-6160878487
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014042637.5LeLXIY0IePgPZJbPKdz4mtqMVOFnOtNSY_D4eOyq3U@z>

Changes on top of `3bbc5f81`, from a review of the whole stack:

- `installer` is a member of the branch now: the archive unpacked once, which both the userspace build and the kernel module build read.
- `installer32` is the same for the separate i686 archive that drivers older than 391 take their 32-bit libraries from. It exists only where that archive does and the host can build i686, and on aarch64 and on branches without `sha256_32bit` it failed to evaluate before.
- `hardware.nvidia.ibtSupport` reads the driver's value again, so a closed driver that supports IBT no longer gets `ibt=off` on kernels 6.2 and newer.
- `nvidiaPackages.<branch>.lib32` returns the driver's value whenever the driver has one.
- The module links `share/nvidia` into the system profile, where `nvidia-settings` looks for its key documentation. That path exists on NixOS only.
- The README and the verifier's examples use the names the scope has now.
- The unrelated `beszel-agent` PATH change is dropped.
