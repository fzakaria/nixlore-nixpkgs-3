From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: 1.3.1 -> 1.4.1
Date: Sun, 04 Feb 2018 21:18:06 +0000
Message-ID: <34420.c362940466@nixpkgs.nixlore.dev>
In-Reply-To: <34420@nixpkgs.nixlore.dev>
References: <34420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34420#issuecomment-362940466
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp [Apparently Arch is able to build 1.5x from git.](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=tensorflow-git) Might try to dig into it this weekend – when I try to build 1.5, bazel throws errors about infinite symlinks due to the output directory being in the source tree. Setting the output dir to $(mktemp -d) fixes the first part.
[My 1.5x branch](https://github.com/lukeadams/nixpkgs/tree/tf-update)
[Build log pre outdir fix](https://gist.github.com/lukeadams/f7f1ae6481c9abd081fdb346791fb4c2)
