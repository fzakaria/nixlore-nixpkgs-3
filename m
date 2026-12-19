From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: fix restoring system clock from RTC
Date: Sat, 19 Dec 2026 14:51:08 +0000
Message-ID: <586701.c7869122496@nixpkgs.nixlore.dev>
In-Reply-To: <586701@nixpkgs.nixlore.dev>
References: <586701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586701#issuecomment-7869122496
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219145108.1LvLzRh8TxGb8FXyRe_iCL1kUqhtAmLDG5S3uNXV9ng@z>

> @vifino The example in `man 5 chrony.conf` gives the example of `dumpdir` as `/run/chrony`. The example for RTC tracking is the only one which gives `/var/lib/chrony` for `dumpdir`.

@savyajha You're right. Some old Debian versions and old chrony versions put it in `/var/lib/chrony`, but it has been `@CHRONYRUNDIR@` for practically forever. Only googled the manpages, as I was on my phone at the time. Oh well.
Our derivation sets that to `/run/chrony`, so that's what it should be by default.

It shouldn't matter for long-running servers either way, but laptops (to which there might be a benefit) could also be negatively impacted by keeping track of server measurement histories while changing location.
Lets just stick with the default.
