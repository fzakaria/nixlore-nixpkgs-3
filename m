From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: init 5.0
Date: Sun, 01 Oct 2017 14:39:49 +0000
Message-ID: <29541.c333381131@nixpkgs.nixlore.dev>
In-Reply-To: <29541@nixpkgs.nixlore.dev>
References: <29541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29541#issuecomment-333381131
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, thanks for the comments.

I believe the expression is done this way to handle the case on Linux where clang is used to build clang: it still needs access to "some" gcc for glibc/stdlibc++ (wrapper probably handles this) but also for the support libraries like `libgcc` and platform bits like `crtbegin.o`.

I'm not sure if the cc-wrapper is able to reasonably guide clang to those resources, and if it can it might be nice to have the paths given reasonable default values for when using `libclang` or similar?

If there's a clear solution--or a motivated party to sort this out-- I'm all for the change, but otherwise perhaps it's okay as-is :innocent:
