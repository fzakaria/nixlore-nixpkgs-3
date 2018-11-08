From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: build with system llvm and jemalloc
Date: Thu, 08 Nov 2018 12:21:57 +0000
Message-ID: <49557.c436976238@nixpkgs.nixlore.dev>
In-Reply-To: <49557@nixpkgs.nixlore.dev>
References: <49557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49557#issuecomment-436976238
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @danieldk !
I rebased on a newer staging and added a commit taking into account what you found:
* add `-lc++` to `NIX_LDFLAGS`
* make jemalloc parametric to strip or not the `je_ `prefix and forcibly use the prefixed version on rustc

This new commit does not change hashes on linux.
