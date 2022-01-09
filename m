From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Listing clang before or after clang-tools in buildInputs results in a different clangd version.
Date: Sun, 09 Jan 2022 17:13:51 +0000
Message-ID: <76486.c1008338242@nixpkgs.nixlore.dev>
In-Reply-To: <76486@nixpkgs.nixlore.dev>
References: <76486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76486#issuecomment-1008338242
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just fought with `clangd` not being able to find system headers for some time, I'm happy to find that adding `clang-tools` before `clang` in `buildInputs` indeed fixes that!
Out of curiosity, why does the `clang` package outputs binaries for `clangd` and other tools if they aren't wrapped? Or why doesn't it define wrappers like it does for the compiler itself?
