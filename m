From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [NOMERGE] llvm: fix cross-compilation, alternative approach
Date: Tue, 22 May 2018 20:04:42 +0000
Message-ID: <40711.c391122555@nixpkgs.nixlore.dev>
In-Reply-To: <40711@nixpkgs.nixlore.dev>
References: <40711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40711#issuecomment-391122555
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be set because various cmake users will check for it, e.g https://github.com/alisw/clang/blob/master/CMakeLists.txt#L433 (and https://codesearch.debian.net/search?q=CMAKE_CROSSCOMPILING in general)

Well we should probably be setting `CMAKE_SYSTEM` if not `CMAKE_CROSSCOMPILING`.
Would be interesting to see how that goes when we try to cross-compiling projects that check for this.

FWIW upstream cmake added documentation about it's limitations[1] which is why I'm reluctant to say we should clearly set it.  But maybe the right answer is to just set it since that seems right and look at the fallout and handle the cases where those limitations cause problems instead of ignoring it entirely O:).

Alright, you've convinced me :).

Regardless doing that is a big endeavor that may be worth handling separately.

[1] https://gitlab.kitware.com/cmake/cmake/merge_requests/1672/diffs
