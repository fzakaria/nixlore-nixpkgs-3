From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qscintilla: revert bump to fix the build
Date: Thu, 03 May 2018 07:49:00 +0000
Message-ID: <39860.c386216144@nixpkgs.nixlore.dev>
In-Reply-To: <39860@nixpkgs.nixlore.dev>
References: <39860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39860#issuecomment-386216144
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I'd actually agree with you, *however* `libsForQt5.qscintilla` never worked with version 2.10: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.libsForQt5.qscintilla.x86_64-linux

The main reason for this is that in 3391006fd584fadb89fac191407c08a87d307f11 was added a darwin compliancy patch from the homebrew repository which fixes the XCode build of `qscintilla`.
`x86_64-linux` was broken as well as the patch was applied for *each* qt5 build (which I fixed in this PR as well).

As you can see on the `nox-review` output I posted above this will fix *several* packages on `master`. We should at least merge https://github.com/NixOS/nixpkgs/pull/39860/commits/be153f6323599a0128d384471c42e1f10d0a1f00 to fix the Linux builds and maybe even the revert (and let somebody try another bump in case he's able to test (and optionally rebase) the Darwin patch).
