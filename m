From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang link time optimization not working on OSX
Date: Sat, 07 Oct 2023 11:47:31 +0000
Message-ID: <19098.c1751691214@nixpkgs.nixlore.dev>
In-Reply-To: <19098@nixpkgs.nixlore.dev>
References: <19098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19098#issuecomment-1751691214
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 2 tools that need to be adjusted to make things work:
* It seems that the default linker on darwin does not understand `lto` objects, this can be worked around by using the compiler driver with `-fuse-ld=lld`.
* The `ar` tool from llvm changes behavior when it is called as just `ar`, as it is done in nixpkgs. In this case the lto objects aren't archived correctly and won't have any symbols. We actually need to invoke it as `llvm-ar` to get it to work correctly.

Regarding `lld`, I'm not sure why it is not default anyways, maybe someone here know more?
Regarding `ar`, the real binary is actually named `<targetprefix>-llvm-ar`, but it is called through a chain of symlinks, and none of those have the `llvm` component in their name.
