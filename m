From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 79.0.3945.88 -> 79.0.3945.117
Date: Fri, 24 Jan 2020 08:10:47 +0000
Message-ID: <77299.c578032671@nixpkgs.nixlore.dev>
In-Reply-To: <77299@nixpkgs.nixlore.dev>
References: <77299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77299#issuecomment-578032671
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos right, I do not plan to make chromium PRs, as I removed my desktop Linuxes for now. Yes, I believe chromium could use another maintainer/tester on x86_64.

If you would like to track upstream's releases, I recommend following the feed on https://chromereleases.googleblog.com/ and filtering for "Stable Channel Update for Desktop". Typically, within a few hours of an upstream release being available, a source tarball is also available and `pkgs/applications/networking/browsers/chromium/update.sh` can be used to update `upstream-info.nix`. Note that when upstream does not have a tarball yet, `update.sh` may silently fail to update a hash in `upstream-info.nix`, making it look like the version was updated while retaining the old hash.

In upcoming releases, I expect WebGL to break again because of a libGLESv2.so loading issue that [this patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/patches/dont-use-ANGLE-by-default.patch) is working around, watch out for that.
