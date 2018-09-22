From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/installer: prevent race between parted and udev
Date: Sat, 22 Sep 2018 00:27:28 +0000
Message-ID: <47155.c423702722@nixpkgs.nixlore.dev>
In-Reply-To: <47155@nixpkgs.nixlore.dev>
References: <47155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47155#issuecomment-423702722
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed the races myself at some point as well: 
https://github.com/NixOS/nixpkgs/pull/40230#issuecomment-388513572

I have a fear that even after this a similar race condition exists. Namely, udev can still be holding the partition devices open during the time mkfs programs or mdadm are run and want to open the partition for exclusive access, leading to `Device or resource busy` errors. See e.g. this thread: https://groups.google.com/forum/#!topic/scylladb-dev/u87yHgo3ylU
