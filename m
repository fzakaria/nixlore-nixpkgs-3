From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: make libLLVM.so instead of many .so files
Date: Thu, 04 Feb 2016 21:34:17 +0000
Message-ID: <12759.c180061858@nixpkgs.nixlore.dev>
In-Reply-To: <12759@nixpkgs.nixlore.dev>
References: <12759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12759#issuecomment-180061858
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As is, this PR enables static libraries. I personally think having the static libraries is nice, but we also have the option of not shipping the static libraries and have the package only export the single .so file. Then we have the job of making sure that every package which depends on LLVM knows how to build against the single .so instead of many.
