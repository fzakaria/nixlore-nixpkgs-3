From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zramSwap: allow configure compression algorithm + cleanups
Date: Wed, 02 Jan 2019 00:36:26 +0000
Message-ID: <52991.c450768733@nixpkgs.nixlore.dev>
In-Reply-To: <52991@nixpkgs.nixlore.dev>
References: <52991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52991#issuecomment-450768733
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've fixed things up.
- one more old race condition hunted!
- replaced integer math with floating math!
- introduced `swapDevices`. In general, zram and swap are not same, you can allocate zram device and use it as regular block device, including compressed tmpfs usage. So, one can set 1 device for swap, and 1 for other things. Previously it required lots of hacking.
- for those who use several zram devices added a warning that this may be misusage. The warning can be disabled by explicitly setting `zramSwap.swapDevices`.
- documentation, documentation
- and finally, **zstd is default now**!

cc for review @worldofpeace @Infinisil @bjornfor @wmertens @wizeman
