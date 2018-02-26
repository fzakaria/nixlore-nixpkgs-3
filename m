From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: fix source tarball
Date: Mon, 26 Feb 2018 23:10:56 +0000
Message-ID: <35686.c368684661@nixpkgs.nixlore.dev>
In-Reply-To: <35686@nixpkgs.nixlore.dev>
References: <35686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35686#issuecomment-368684661
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it needs `depsBuildBuild = [ buildPackages.stdenv.cc ];` to fix on cross (and add buildPackages as argument at top).

Otherwise it complains about not being able to find a native C compiler.
