From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm package has broken symbolic link libLLVM.so
Date: Sat, 26 Nov 2016 19:32:58 +0000
Message-ID: <20723.c263081367@nixpkgs.nixlore.dev>
In-Reply-To: <20723@nixpkgs.nixlore.dev>
References: <20723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20723#issuecomment-263081367
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: if someone's searching for it there explicitly, it's a bad location in any case. (EDIT: that doesn't mean I won't fixup the failure to move the link.)

Here's how I'm finding it:

https://github.com/andrewrk/zig/blob/master/cmake/Findllvm.cmake#L32

Seems pretty innocuous to me.

In fact I'm surprised this didn't break more things. I'm pretty sure this is the best way to link against LLVM on nixos. For example if clang did it then we would probably make clang faster on nixos (See #19195)

Thanks for the quick fixup! I'm using the fixup to work on the project in a nix-shell :+1:
