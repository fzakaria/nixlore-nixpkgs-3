From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix inconsistent caching of VM xchg dirs
Date: Wed, 27 May 2020 20:10:15 +0000
Message-ID: <82258.c634913148@nixpkgs.nixlore.dev>
In-Reply-To: <82258@nixpkgs.nixlore.dev>
References: <82258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82258#issuecomment-634913148
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a thorough look at these syncs now.
- with xchg dir caching, [this sync](https://github.com/NixOS/nixpkgs/blob/798fcaafa4e9212e13c04f101794be83fbd56ba9/nixos/lib/test-driver/test-driver.py#L621) is needed to commit the VM data to the host. This sync can be removed when removing caching. 
I'm now removing this sync in my original commit.
- the 3 other syncs in `copy_from_host` and `copy_from_vm` try to transfer host data changes to the VM, but this is pointless (irrespective of xchg dir caching) because 1) syncing in the VM can't possibly pull in host data and 2) 9p is accessing the host filesystem on the cached layer anyways, so even syncing on the host would have no effect in the VM.
(@flokli, would you consider this reasoning to be correct?)
I'm removing these syncs in a separate commit.
