From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Reverts kernel bump + patch
Date: Sat, 02 Feb 2019 17:54:50 +0000
Message-ID: <55092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55092
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This affected users of the unstable branch in an "untenable" way. #54508, once merged, will allow us to catch similar regressions.

See

 * #48828
 * #54509 

Hopefully we can have a resolution for the issues before the 19.03 release.

cc @peti @bachp

We don't have "unstable" release notes, but if we had some, we'd include something along the line:

> The default kernel has been downgraded back to the 4.14 LTS. This will affect all the default images built by the project, especially notable the sd_card image for aarch64 has never previously been built with the 4.14 kernel. End-users of either new hardware or fussy hardware might want to verify which kernel they are using before rebuilding and rebooting to keep track of potential regressions after boot.
>
> Please note that the `new_kernel` variants, which would help with this issue for users needing an installation media with a new kernel, haven't been build since the addition of ZFS to the default build for the installers. cc @grahamc / PR #51090
>
> ```
> in job ‘nixos.***_new_kernel.***-linux’:
> Linux v4.20.6 is not yet supported by zfsonlinux v0.7.12.
> Try zfsUnstable or set the NixOS option boot.zfs.enableUnstable.
> ```

* * *
 * ✔️ Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55092
base-commit: 3b698b537c506eeb1e50edc87bb990f84d6eccc7
