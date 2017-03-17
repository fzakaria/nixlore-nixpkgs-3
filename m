From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.grub.useOSProber doesn't seem to work.
Date: Fri, 17 Mar 2017 17:22:53 +0000
Message-ID: <23958.c287418077@nixpkgs.nixlore.dev>
In-Reply-To: <23958@nixpkgs.nixlore.dev>
References: <23958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23958#issuecomment-287418077
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently https://github.com/NixOS/nixpkgs/blob/427edf1e5d677795d20ebd8c8729a5f1bee20c96/nixos/modules/system/boot/loader/grub/install-grub.pl#L550 and https://github.com/NixOS/nixpkgs/blob/427edf1e5d677795d20ebd8c8729a5f1bee20c96/nixos/modules/system/boot/loader/grub/install-grub.pl#L567 don't seem incompatible.
That suggest (I didn't check) that both grubEfi and grub can in some cases be installed at the same time.
Then, your code would take none of the two branch.
