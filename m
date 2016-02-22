From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade the nightly rust on 15.09
Date: Mon, 22 Feb 2016 19:26:11 +0000
Message-ID: <13371.c187331634@nixpkgs.nixlore.dev>
In-Reply-To: <13371@nixpkgs.nixlore.dev>
References: <13371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13371#issuecomment-187331634
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few comments:
1. Updates should generally be done on the `master` branch, and if necessary, the commits should later be backported to the `release-15.09`. This means you should rebase your patch on `master`.
2. The attribute `shortVersion` should be set to the date of the `srcRev` commit, so that people know when Rust was last updated.
3. The commit message should also follow the guidelines from `CONTRIBUTING.md`, specifically, it should be named something like `rustcMaster: 2015-08-09 -> 2016-02-xx`
4. Why did you remove the patch that makes `rustc` call the `cc`/`ar` commands with their full path?
It's generally a good idea to do the latter because otherwise, it will pick up whatever is in the path (assuming there even is something in the path), which may or may not be the right `cc`/`ar` command (e.g., if using Nix in a different distro, it will likely pick up the distro's compiler/archiver, which may not even be installed, rather than Nix's).
