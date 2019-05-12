From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Disable VirtualBox guest modules.
Date: Sun, 12 May 2019 07:18:03 +0000
Message-ID: <60938.c491571582@nixpkgs.nixlore.dev>
In-Reply-To: <60938@nixpkgs.nixlore.dev>
References: <60938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60938#issuecomment-491571582
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review per https://nixos.org/nixpkgs/manual/#reviewing-contributions-package-updates

##### Reviewed points

- [x] package name fits guidelines (*not changed*)
- [x] package version fits guidelines (*not changed*)
- [x] package build on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [ ] all depending packages build (*not tested*)

Notes on testing:

- Tested after rebasing onto current `nixos-unstable` channel (bc94dcf500286495e3c478a9f9322debc94c4304).
- Booted x86_64-linux 4.19.41 (compiled with pull request applied) inside virtualbox.
- Mounting a vboxsf filesystem with original guest additions 5.2.18 works without problems.
- The video driver from the original guest additions 5.2.18 is apparently working -- checked with "Auto-resize Guest Display" option.
- These kernel versions compile without error with the pull request applied: 4.4.179, 4.9.174, 4.14.117, 4.19.41, 5.0.14, 5.1 (tested by building the kernel config package and the kernel package with nix).
- Besides 4.19.41, I haven't booted any of those kernels for testing.

##### Comments

- This pull request touches the kernel's `common-config.nix` (only). The head comment of this file gives some clear instructions on changing the kernel's configuration: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/common-config.nix . It appears to me that the pull request at hand satisfies these instructions.
- Notifying kernel maintainer: @thoughtpolice
- Notifying virtualbox guest additions maintainer: @svanderburg
- virtualbox itself got updated to version 6 a few days ago: https://github.com/NixOS/nixpkgs/pull/60943 . However, I don't expect it to interfere with the pull request at hand.
- Summary: To me this appears suitable for merging :+1:
- The issue https://github.com/NixOS/nixpkgs/issues/58127 , which gets fixed by this commit, also hounds NixOS 19.03 if used with the default kernel 4.19. Therefore I suggest to backport this commit to release-19.03 .
