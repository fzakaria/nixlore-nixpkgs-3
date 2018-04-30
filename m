From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm: factor out compiler-rt, fix libstdcxxStdenv sanitizer headers
Date: Mon, 30 Apr 2018 22:06:19 +0000
Message-ID: <39743.c385543117@nixpkgs.nixlore.dev>
In-Reply-To: <39743@nixpkgs.nixlore.dev>
References: <39743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39743#issuecomment-385543117
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

It's unfortunate that no one knows why we built this as part of LLVM in the first place.  Did something need it? xD.

But a variety of very basic testing shows things working as they should, on both glibc and musl.

Do none of the other components need or benefit from compiler-rt?

Also, might be worth doing the same for LLVM5 and seeing what the Darwin builders think of the change-- to exercise clang-based stdenv's and get ahead of possible problems when eventually moving to LLVM6 as default.

Does this sound reasonable, @NixOS/darwin-maintainers ? Have some build cycles to spare? :)
