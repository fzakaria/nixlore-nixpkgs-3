From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkd: don't managed interfaces set up by script
Date: Wed, 25 Sep 2019 09:25:12 +0000
Message-ID: <48811.c534934916@nixpkgs.nixlore.dev>
In-Reply-To: <48811@nixpkgs.nixlore.dev>
References: <48811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48811#issuecomment-534934916
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing to note here: Matching for `wlp*` or `en*` is not enough to cover all potential use case unfortunately. For instance there is also `ww*` for WWAN devices which in some cases also do DHCP. Additionally, matching with `Type=` is also not particularly useful because even though it is set to `"wlan"` for wifi devices, normal ethernet cards don't have a type. (You can check with `udevadm info /sys/class/net/<IFNAME>` and look for the `DEVTYPE` property.)

This situation is very unfortunate and doesn't leave us with anything useful to match for to replicate the previous behavior or migrate to a more sensible one for `networking.useDHCP`.
