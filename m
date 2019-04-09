From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.3.0 -> 0.4.0
Date: Tue, 09 Apr 2019 07:23:17 +0000
Message-ID: <59198.c481134146@nixpkgs.nixlore.dev>
In-Reply-To: <59198@nixpkgs.nixlore.dev>
References: <59198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59198#issuecomment-481134146
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 08 Apr 2019 23:39:12 -0700, Andrew Kelley <notifications@github.com> wrote:
> andrewrk approved this pull request.
>
> The default cmake build is Debug, which is fine considering this is the stage1 C++ compiler which really doesn't need to be Release. But Release would be fine too. I think it's fine either way.
>
> >    };
>
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ llvmPackages.clang-unwrapped llvmPackages.llvm libxml2 zlib ];
>
> -  cmakeFlags = [
> -    "-DCMAKE_BUILD_TYPE=Release"

The cmake setup-hook doodad actually sets this by default these days,
and just double-checked the `nix log` to confirm I see it there too :).

So this was meant as a small cleanup not a functional change :).

>
> No more release?
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/59198#pullrequestreview-224214901Non-text part: text/html
