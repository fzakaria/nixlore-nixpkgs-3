From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] [WIP] NixOS integration of nixpart
Date: Sat, 14 Jan 2017 11:38:48 +0000
Message-ID: <21403.c272618812@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403#issuecomment-272618812
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The way to achieve determinism (config-wise) is that whenever we match a device we first check whether partitioning has already happened (which is the tricky part here)

If we know what filesystem should be on particular partition, can't we actually check if it is(blkid -o value -s TYPE /dev/block/device), and format if no filesystem is found? While this requires for partitions to be formated, labes or uuids could be used in rare cases where no filesystem is on partition.

One other idea is to put devspec to some system path(/boot), so everytime devspec would be changed and applied old devspec partition information would be taken into account.
