From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Allow setting the boot root explicitly
Date: Wed, 30 Apr 2014 20:32:22 +0000
Message-ID: <2456.c41846542@nixpkgs.nixlore.dev>
In-Reply-To: <2456@nixpkgs.nixlore.dev>
References: <2456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2456#issuecomment-41846542
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sets the root to "", which is wrong. For example, suppose `/boot` is a btrfs subvolume `boot`. The current script will see that `/boot` and `/` are on different devices and set the root to "" and thus for example say in the config that the kernels live in `/kernels/whatever`. But from grub's perspective, the files are actually at `/boot/kernels/whatever` (well technically `(hd0)/boot/kernels/whatever`) and so the system doesn't boot.
