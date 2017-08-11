From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a Cross Compiler for a Bare Bones Freestanding Program (Bootloader/OS)
Date: Fri, 11 Aug 2017 14:53:40 +0000
Message-ID: <28160.c321835422@nixpkgs.nixlore.dev>
In-Reply-To: <28160@nixpkgs.nixlore.dev>
References: <28160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28160#issuecomment-321835422
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah that osdev tutorial. Is `elf` really an ABI? Or is it just something just something thrown in the name? It's a bit confusing that sometimes those names are actually parsed, and sometimes they're just black-box names. Regardless, `elf` can be added in `lib.systems.elaborate` if we want.

`stdenvNoCC` along with `gccCrossStageStatic` can get you a wrapped toolchain without libc (CC @cleverca22), but I'd like to see something better as per https://github.com/NixOS/nixpkgs/issues/26004
