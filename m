From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: make libLLVM.so instead of many .so files
Date: Tue, 02 Feb 2016 08:31:50 +0000
Message-ID: <12759.c178442602@nixpkgs.nixlore.dev>
In-Reply-To: <12759@nixpkgs.nixlore.dev>
References: <12759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12759#issuecomment-178442602
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa will perform better if it links against libLLVM.so instead of individual shared libraries. It will also perform better if it statically links against the .a files, but the tradeoff there is +95MB.

Statically linking sounds nice to me, but if for some reason the extra file size is not acceptable, then I think it would be worth it to try to get the mesa package to work with libLLVM.so.
