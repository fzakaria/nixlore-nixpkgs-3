From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Emscripten 1.37.16 to 1.37.36
Date: Mon, 19 Mar 2018 23:08:41 +0000
Message-ID: <37291.c374416411@nixpkgs.nixlore.dev>
In-Reply-To: <37291@nixpkgs.nixlore.dev>
References: <37291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37291#issuecomment-374416411
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Unfortunately, the wasm backend in LLVM isn't nearly mature enough for most people's use cases. The compiler is fine, but it lacks critical components like libc. I've been getting by without by just porting stuff myself, but it's all very thrown-together and I probably wouldn't recommend it to be anyone's default at the moment. Emscripten is a reasonably production ready toolchain, plus it supports compiling to JS. As much as I dislike Emscripten, I think it'll be here for a while until the wasm story gets more fleshed out as a proper cross target.

That said, I'm not super happy seeing all kinds of special cases for Emscripten in nixpkgs. As a toolchain, Emscripten is really poorly designed.
