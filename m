From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Major tesseract improvements
Date: Wed, 19 Dec 2018 12:30:23 +0000
Message-ID: <52379.c448579000@nixpkgs.nixlore.dev>
In-Reply-To: <52379@nixpkgs.nixlore.dev>
References: <52379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52379#issuecomment-448579000
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. If we split `bin` and `man`, we can't run `man tesseract` inside `nix-shell -p tesseract` (or even from profiles built with `nix-env`, I haven't tested that). So I'd strongly vote against that split.

2. If we split outputs `out` and `lib`, we also have to create an additional `data` output. 
   Reason:  Outputs `out` and `lib` create a cyclic output depency which isn't allowed by the builder:

   `bin/tesseract` in `out` references `lib` in `lib`
   and
   `lib/libtesseract.so.3.0.5` in `lib` references `share` in `out`

   If we have a `data` output, we'd be force to create it (as empty dirs) in the tesseractBase builders.

   We could also patch the autoconf phase to avoid the extra `data` output.
   In any case, we add extra complexity.

3. Even if we have successfully split the `tesseractBase` outputs, the `tesseractWithData` gets still more
   complicated. We have to:
      - copy the `lib` output and patch it.
      - symlink `$dev/lib/include
      - copy and patch `$dev/lib/pkgconfig`, `$dev/nix-support/propagated-build-inputs`.
   
It's all doable, but I don't think we gain much from it.
So I'd propose to keep things as they are.
