From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a Cross Compiler for a Bare Bones Freestanding Program (Bootloader/OS)
Date: Sat, 12 Aug 2017 09:09:22 +0000
Message-ID: <28160.c321968088@nixpkgs.nixlore.dev>
In-Reply-To: <28160@nixpkgs.nixlore.dev>
References: <28160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28160#issuecomment-321968088
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I'm not sure if `elf` is really an ABI. But since you're using the LLVM parsing system, I want to point out that the equivalent target specification for `i686-elf` on gcc for llvm is in fact `i686-pc-none-elf`. Where did I get this? Here:

> `--target=i686-pc-none-elf -march=i686`
> http://wiki.osdev.org/LLVM_Cross-Compiler#Usage

So if LLVM supports such a target flag, then perhaps `/lib/systems/parse.nix` should as well?

I did have a skim over the llvm source, but I'm not familiar with LLVM's codebase, so I don't have a comment there. But where did you mean when you said "I guess there is an `elf` there, interesting."?

The other issue is that there is no `--target` configure flag set for binutils expression atm at master. While the osdev tutorial says that there needs a target flag setting. Also you even have a comment about this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/binutils/default.nix#L93-L99 I'm not sure if this is relevant as well.

One more question. How does crossSystem translate to buildPlatform, hostPlatform and targetPlatform? Because I'm running on x86_64-unknown-linux-gnu. And so I expect that buildPlatform and hostPlatform to be both x86_64-unknown-linux-gnu, because I am building the compiler and running the compiler on the same system, but I'm targeting code to a freestanding i686-elf. I did have a read of the new manual regarding these three properties, but I didn't quite understand this particular situation.
