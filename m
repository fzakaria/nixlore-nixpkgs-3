From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: isArm -> isAarch32
Date: Tue, 20 Mar 2018 13:28:47 +0000
Message-ID: <37401.c374597360@nixpkgs.nixlore.dev>
In-Reply-To: <37401@nixpkgs.nixlore.dev>
References: <37401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37401#issuecomment-374597360
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolutely no. Just because the ARM Ltd. marketing department decides to come up with a new name for an instruction set that had been called 'ARM' for over 25 years does not mean it's a good idea to follow. Just as well Intel's marketing calls the 32-bit x86 architecture IA-32 and nobody calls it that either.

Next to everything in the open-source ecosystem calls this architecture ARM. `uname -m` on Linux will return something like `armv7l`. The GNU target triplets will start with `arm`. `builtins.currentSystem` on Nix will return something like `"armv7l-linux"`. A GCC built to generate ARM code calls itself `arm-linux-gnueabihf-gcc` or something of that sort.

Thumb is not relevant to the discussion since ARM and Thumb instruction encodings can transparently call into each other within the same program. It's an implementation detail that ordinary programmers don't need to care about most of the time. E.g. even if you're compiling code for those ARM microcontrollers which only support Thumb instructions, you don't use a `thumb-none-eabi-gcc`, you use a `arm-none-eabi-gcc`.

Now for AArch64, indeed some people made the annoying decision to be different and call it `arm64`. But nevertheless, that won't change the fact that there `uname -m` on Linux will return `aarch64`. The GNU target triplets will start with `aarch64`. `builtins.currentSystem` on Nix will return`"aarch64-linux"`. A GCC built to generate AArch64 code calls itself `aarch64-linux-gnu-gcc` or something of that sort.

The current names used in Nixpkgs are widely-used standard names. The proposed name is inventing a yet another naming convention used by nobody else.
