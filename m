From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Removes zfs from only the "new_kernel" installer variants
Date: Sat, 28 Sep 2019 17:24:54 +0000
Message-ID: <59863.c536208982@nixpkgs.nixlore.dev>
In-Reply-To: <59863@nixpkgs.nixlore.dev>
References: <59863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59863#issuecomment-536208982
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we remove zfs on these images we should either remove it from all install mediums or not at all since this is an invisible difference only waiting for users to trip on it and start getting confused.

I agree, this is a reason why this hasn't progressed further yet.

> Another option would be to always use the latest Linux kernel compatible to zfs.

Sometimes they get EOL'd before the next is compatible. This means that we may have "new kernel" pointing to the LTS (e.g. 4.19 last not EOL'd version) sporadically.

This not something that is exactly under our control.

We really are between a rock and a hard place here, the kernel advancing, and zfs not being ready for stable yet for weeks at a time.

* * *

We may want to review the policy on including zfs on all installer media. We may want to make it only on the media we can support adding zfs to, meaning LTS.

While this may be confusing at first, we could be doing this by having those media:

 * `installer_lts-kernel[_zfs]`
 * `installer_latest-kernel[_zfs]`

Always specifying the kernel type in the media name, and always appending `_zfs` as a "feature" flag.

The only published variants would be:

 * `installer_lts-kernel_zfs`
 * `installer_latest-kernel`

This would at least reduce confusion about the features of the available media, by making it something that is *described* in their names. Thus, removing the "invisible" difference in features.

This example skipped over the `_graphical` feature flag that should also be considered the same.

 * `installer_lts-kernel_zfs_graphical`
