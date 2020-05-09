From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_7.compiler-rt fails to produce output path on armv7l
Date: Sat, 09 May 2020 13:19:53 +0000
Message-ID: <87266.c626175271@nixpkgs.nixlore.dev>
In-Reply-To: <87266@nixpkgs.nixlore.dev>
References: <87266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87266#issuecomment-626175271
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some progress, it seems to be taking the target arch from the triplet given to `CMAKE_C_COMPILER_TARGET`, even if you override the target arch with a flag. Printf debugging showed me that it does this halfway through the configure phase, it's armhf in the beginning if I set the flag.  

Setting the compiler target to `armhf-unknown-linux-gnueabihf` instead of `armv7l-unknown-linux-gnueabihf` makes it find its target and compile successfully.

Does  `CMAKE_C_COMPILER_TARGET` have any importance outside the build process?
