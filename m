From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mostly blank screen after x-updates merge.
Date: Wed, 24 Oct 2012 07:50:33 +0000
Message-ID: <163.c9730689@nixpkgs.nixlore.dev>
In-Reply-To: <163@nixpkgs.nixlore.dev>
References: <163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163#issuecomment-9730689
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news!  Updating libdrm and mesa fixes the issue.

But first, a quick workaround in case anyone is having the same issue: disable KMS by passing the nomodeset kernel parameter (e.g. add extraKernelParams = [ "nomodeset" ] to configuration.nix).

Now, the real fix is to update libdrm (which requires updating mesa too [0]).  I have tested [1], which is based on old commit along the x-updates branch; for a rebased version, see (2) (but it is still compiling, so I can't guarantee that it works).

I will submit a pull request once I've verified that the rebased version works, but I might not be able to do that for another 24 hours.  Unfortunately, it involves rebuilding xorg: so let me know if I should make the pull request against some *-updates branch instead of master, but I personally would prefer to see it on master since X+radeon+KMS is broken without it.

Thanks to erc and MrCooper in #radon on Freenode:
< MrCooper> falsifian: looks like your problem is that xf86-video-ati was built without KMS support, which is indeed most likely due to old libdrm_radeon

[0] https://bugs.freedesktop.org/show_bug.cgi?id=50280#c3
[1] https://github.com/falsifian/nixpkgs/commit/d5f6a20b125184b81d18d89f487c3c43d86bef6b
(2) https://github.com/falsifian/nixpkgs/commit/1b22b3c929cb46ea0d5641c2c3efa7f66f45a81c
