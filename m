From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Darwin support for Swift
Date: Sat, 13 Aug 2022 19:42:40 +0000
Message-ID: <37473.c1214212832@nixpkgs.nixlore.dev>
In-Reply-To: <37473@nixpkgs.nixlore.dev>
References: <37473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37473#issuecomment-1214212832
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two weeks passed, another update:

Domen Kožar was kind enough to reimburse the hardware costs via OpenCollective, so that’s great! My time is still my own so far, and I believe I’ve been at this for 2 to 3 days a week for almost two months now. So, bigger effort than expected!

I wrote a small bash + jq tool ‘swiftpm2nix’ (to avoid ‘swift2nix’, because there are already two of those) that generates a Nix expression for fetching project dependencies, and a configurePhase snippet that prepares everything for `swift-build` to work offline. Using this, I was able to successfully bootstrap swiftpm with itself on Linux.

I also added a small setup-hook, so that `nativeBuildInputs = [ swiftpm ];` gives you a default buildPhase and checkPhase, plus a helper `swiftpmBinPath` that can help you find build products when writing an installPhase for your package.

Using these integrations, I was also able to package other toolchain components: swift-docc, sourcekit-lsp, swift-driver.

I’m now tackling issues on Darwin again.

I first ran into https://github.com/NixOS/nixpkgs/pull/181485. This took some debugging, because I was not immediately using the right search terms and trying my own hand at fixing it.

After that, I ran into an assertion failure in `ld`. This again led to several days of debugging. One of the solutions I attempted was to simply upgrade cctools, which unfortunately didn’t work, but I made a PR for any way: https://github.com/NixOS/nixpkgs/pull/185656. I eventually debugged the issue with lldb, and discovered that https://github.com/NixOS/nixpkgs/pull/181485 was the cause, and created a workaround in https://github.com/NixOS/nixpkgs/pull/185766.

The reason I went down this path was because I was trying to introduce LLVM >=12 into the build, because Swift uses `@available` checks that are only implemented as of that version.

I was still seeing link errors related to `@available`, and it turns out our compiler-rt doesn’t contain any builtins on Darwin. It’s a little surprising this hasn’t caused trouble before. I fixed this on my swift branch, but haven’t created a PR yet, because I first need some improvements in xcbuild, for which I created https://github.com/NixOS/nixpkgs/pull/185969.

Next, I discovered `import Darwin` doesn’t work because libsystem doesn’t contain the required modulemaps. PR: https://github.com/NixOS/nixpkgs/pull/186251

I’m now at a point where it looks like ObjC interop is using Swift modules that may be binary-only in the macOS SDK, and figuring out what to do with those.
