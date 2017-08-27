From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uutils/coreutils
Date: Sun, 27 Aug 2017 14:50:50 +0000
Message-ID: <28114.c325203161@nixpkgs.nixlore.dev>
In-Reply-To: <28114@nixpkgs.nixlore.dev>
References: <28114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28114#issuecomment-325203161
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for the delay at first.

> This rewrite is not compatible with the GNU coreutils. 

I'm aware of this. I just proposed an approach to switch the `coreutils` package just for system-wide testing purposes.

> I had contemplated using a package override and just make coreutils equal to uutils-coreutils

This is actually the better approach. Furthermore this is something anyone can do locally, so @fpletz shouldn't have concers with it as it shouldn't affect code in `nixpkgs` for now :-)

> Could you just wrap this into a PR then?

I'll certainly do. However we have to wait for #28459 since the latest revisions of `uutils-coreutils` require Rust 1.19 (I'm currenty using an older revision from July 2017 locally). I checked out this change tried to compile uutils-coreutils against the new Rust compiler, but it cargo builds seem to fail (https://github.com/NixOS/nixpkgs/pull/28459#issuecomment-324858946)
