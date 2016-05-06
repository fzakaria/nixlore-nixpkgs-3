From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: 4.5.2 -> 4.5.3
Date: Fri, 06 May 2016 15:34:43 +0000
Message-ID: <15277.c217476451@nixpkgs.nixlore.dev>
In-Reply-To: <15277@nixpkgs.nixlore.dev>
References: <15277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15277#issuecomment-217476451
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus problem is I have not yet leapt into changing the grsecurity builder, so it relies almost completely on the auto configuration, with a few overrides, which needs to change for the distro kernel.

If the mounting occurs in the sandbox, it's quite likely blocked by the chroot protections (`GRKERNSEC_CHROOT_MOUNT` specifically). Otherwise, there's only the read-only mount protection that _could_ interfere, afaik, but I wouldn't think it'd be enabled by the autoconfig.
(EDIT: grsec will typically write audit info to dmesg, so that'd be the first place to look).

`nixos-rebuild switch` on NixOS should work out of the box, so I consider this a bug.

I don't actually run NixOS directly, but I will see about debugging this in a vm.
