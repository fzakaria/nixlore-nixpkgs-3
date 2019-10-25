From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_zerotierone:_can_no_longer_reach_cloud_based_VM_after_19.03?= =?utf-8?q?=E2=86=9219.09_update?=
Date: Fri, 25 Oct 2019 03:47:23 +0000
Message-ID: <71955.c546189168@nixpkgs.nixlore.dev>
In-Reply-To: <71955@nixpkgs.nixlore.dev>
References: <71955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71955#issuecomment-546189168
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the source of this issue is: fe3da83b7e26b6f7cdde7a457a794c215d16e969 (this commit under 19.09 branch: b4c2e6b6c50008a4e6c35f44a36285fca07bca8d)
This commit loads the `tun` module at boot if `boot.enableContainers` is enabled (which it is by default).

I found this by bisecting nixpkgs with my own nixos test for zerotier connectivity: https://github.com/danielfullmer/nixos-config/blob/master/tests/zerotier/default.nix
It fails while trying to ping the remote computer as well.
I just did a workaround is to set `boot.enableContainers = false` for the time being:
https://github.com/danielfullmer/nixos-config/commit/ba91641c7ae54525182b65460c82fb60d73c8d29

I was considering making an issue for this--but since I could not reproduce this issue in any of my physical machines I wasn't sure if it was a genuine issue, or just an issue with my custom test.

It's interesting that it fails on vultr as well as under nixos tests/qemu, but not on physical machines. I can't think of a reason why loading "tun" early would cause this, and I don't have any great idea about how to continue debugging the underlying cause.
