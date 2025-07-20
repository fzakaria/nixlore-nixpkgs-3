From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request intel oneapi
Date: Sun, 20 Jul 2025 21:32:49 +0000
Message-ID: <74148.c3094806411@nixpkgs.nixlore.dev>
In-Reply-To: <74148@nixpkgs.nixlore.dev>
References: <74148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74148#issuecomment-3094806411
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blenderfreaky thank you for the awesome points of reference! I've actually been looking for better documentation on these for few weeks had not seen the `C` wiki 😅 

> I'd greatly appreciate it if you could try out my PR and play around with the compiler a bit.

I was trying to get `icx` and `icpx` to work first, others are bit out of scope for me. 

@Mic92 I've read the `C` (custom `stdenv.mkDerivation` guide) @blenderfreaky mentioned above and we will probably need something like this for `Intel LLVM` environments, just like `pkgs.clangStdenv` or `ROCm LLVM` for `ROCM` supported environment like what `pkgs/by-name/ol/ollama/package.nix` uses. 

@Mic92 We probably need your expert help or someone who has an in-depth knowledge of this nix setup of the entire C `stdenv` toolchain to get this all working.

I generally wished(like most people) nix had better documentation, types and REPL integration like the `pkl` languages features as a configuration language. This whole thing looks awesome, when I read the `pkgs/build-support/cc-wrapper/default.nix`, however that 1k LOC also scares me 😅
