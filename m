From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Tue, 17 Oct 2017 13:01:05 +0000
Message-ID: <30484.c337223742@nixpkgs.nixlore.dev>
In-Reply-To: <30484@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-337223742
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Applying the patch to binutils would cause a dependency on autoconf/automake during early stdenv bootstrap.

Right now, binutils itself is built the same as before---stock, rebuilding those libs. This is also gross, but means stdenv avoids those issues. If I successfully upstream the patch or something like it, then we won't need to regenerate anything avoiding the dep. That would be a good time to make the binutils and gdb use these.

> The patch will probably make maintaining binutils significantly harder.

That's why I'm committing to maintain these new derivations and upstreaming the patch. If I suddenly go missing, well, one can revert and alias the new derivations to binutils. That's the best insurance I can offer :).

> I don't really understand the motivation. What is the "combinatorial conditional soup"?

1. The multiple outputs mess: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/binutils/default.nix#L53-L56 .  Do note I want to soon™ get Linux<->Darwin cross compiling working; I fear even more logic will be needed for the outputs for that.

   If binutils is just for the binaries, we can scrap all those and just do `"out"`. I'd statically link to prevent derivations using libs from binutils, and then switch back to dynamic linking once the patch is upstreamed and binutils can depend on these new derivations.

2. `binutils` vs `binutils-raw`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L6930-L6933 We don't fake `gcc`, for example, on Darwin, so this strikes me as unnecessarily incongruous and confusing.

   That binutils executables are usually wrapped in cc-wrapper makes it all the more so. That's a lot of indirection to wrap one's mind around on Darwin!
