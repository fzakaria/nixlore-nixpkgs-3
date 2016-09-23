From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: set default for boot.tmpOnTmpfs to true
Date: Fri, 23 Sep 2016 01:52:11 +0000
Message-ID: <17494.c249080618@nixpkgs.nixlore.dev>
In-Reply-To: <17494@nixpkgs.nixlore.dev>
References: <17494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17494#issuecomment-249080618
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The more common name seems to be "tmp on tmpfs" ([[1]](https://en.opensuse.org/openSUSE:Tmp_on_tmpfs) [[2]](https://insights.ubuntu.com/2016/01/20/data-driven-analysis-tmp-on-tmpfs/) [[3]](https://wiki.centos.org/TipsAndTricks/TmpOnTmpfs)  [[4]](https://fedoraproject.org/wiki/Features/tmp-on-tmpfs)), so I suggest keeping that.

Regarding large builds, I see multiple options. Adding a meta-attribute for build expressions that use large files is not an elegant solution. Build servers (Hydra or otherwise) that do builds with large files can set `boot.tmpOnTmpfs` to false. Ideally, there would also be a way with `nix-build` to perform the build in `/var/tmp` instead of `/tmp`, which could be used when developing for builds that use large files.

Builds could also all be done in `/var/tmp`, but `/tmp` is the semantically correct location and using a tmpfs for builds makes sense given that Nix systematically removes the build folder once the build is done. Doing builds using a tmpfs should make them faster since it will download and write files to volatile memory instead of disk. Reads are already usually cached by the kernel when there is memory available.
