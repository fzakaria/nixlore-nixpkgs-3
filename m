From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a Cross Compiler for a Bare Bones Freestanding Program (Bootloader/OS)
Date: Sat, 12 Aug 2017 14:05:50 +0000
Message-ID: <28160.c321983396@nixpkgs.nixlore.dev>
In-Reply-To: <28160@nixpkgs.nixlore.dev>
References: <28160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28160#issuecomment-321983396
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But where did you mean when you said "I guess there is an elf there, interesting."?

http://llvm.org/doxygen/classllvm_1_1Triple.html#a83e907e55fa50e093caa96a0aff96201a456b64e26b8bcdbd8294689615d8a055 is the enum variant or whatever, `parseFormat` is the function in the source I linked originally. The use of this `startsWith` and `endsWith` implies to me that LLVM would recognize a name like `i686-pc-linux-gnu-elf`, and so `i686-pc-none-elf` is actually skipping the 4th component.
