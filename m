From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Tue, 21 Nov 2017 13:12:50 +0000
Message-ID: <30882.c346022433@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#issuecomment-346022433
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work. It does show that we're getting there!

Besides those individual comments on some of the package fixes, improving these things in the cross stdenv should majorly reduce the per-package changes:

- As mentioned before, stdenv should really take care of disabling `doCheck` when cross-compiling, so we don't need to introduce 19 instances of doing that manually.
- `CC_FOR_BUILD` etc. should be set by default in the 
cross stdenv. This should remove 8 instances of that from the series, and hopefully remove 10 instances of putting in `buildPackages.cc` (assuming they use those autotools macros). For reference, here's what buildroot sets: https://git.busybox.net/buildroot/tree/package/Makefile.in?id=17299cd0182df1b4202429a9c567765b3d2510bc#n259
- Maybe it would also help avoiding some of those `AR` problems if the cross stdenv put those to `makeFlags`, given that setting `FOO=bar` on the command line overrides a `FOO=foo` assignment in a Makefile, wheras an `export FOO=bar` doesn't.
