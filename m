From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Darwin support for Swift
Date: Fri, 29 Jul 2022 07:45:02 +0000
Message-ID: <37473.c1198980008@nixpkgs.nixlore.dev>
In-Reply-To: <37473@nixpkgs.nixlore.dev>
References: <37473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37473#issuecomment-1198980008
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized it's been 3 weeks since I gave an update on this, but I'm still making progress. :)

My first attempt was to simply iterate on the existing build to see if I could get it working on Darwin. I spent a good amount of time fighting Swift's `build-script`, but hit a dead end. I got up to successfully building `libswiftCore`, so was actually building some Swift code, but after that I got errors that were difficult to debug, plus I was dealing with spurious failures earlier in the LLVM build, and iterating on the build was slow and difficult in general.

I discovered a little late that `build-script` has a `--dry-run` flag which shows the underlying CMake invocations. I'm now making an attempt at splitting up the build in parts based on that. As it turns out, many of the flags passed to CMake are already defaults, and tying the whole build together using CMake was less magic than expected. This is great, because it allows for reusing existing Nixpkgs infrastructure to deal with CMake, and just gives us more control in general.

In both cases I also worked on wrapping the compiler. I'm applying `cc-wrapper` to the internal Clang in the Swift build, and built a `swiftc` wrapper. This has helped a great deal with hooking up dependencies on Darwin.

For now I'm working on this new approach on Linux, because the hardware is cheaper to rent. (I have [GH Sponsors](https://github.com/sponsors/stephank/) setup if anyone wants to pitch in with these costs, *wink wink*) The hope is it'll translate more easily to Darwin, or at least be easier to debug and iterate on.

Current stage I'm at (on Linux) is that I have a working Nix build of swiftpm via CMake and can use that to build swiftpm itself outside Nix. I want to make a simple swift2nix like solution to complete the bootstrap by building swiftpm with swiftpm. I found 2 existing swift2nix tools, but they appear to be either outdated, or using `builtins.fetchGit` (undesirable because impure and evaluation-time).

It's difficult to share or PR anything at this point, because few things are set in stone. I frequently force push to branches, but that can also change:
- https://github.com/NixOS/nixpkgs/compare/master...stephank:nixpkgs:test/swift is the old Darwin attempt, but contains some stdenv fixes that I'll likely need for the new attempt as well. If any of these fixes are still necessary, they will become separate PRs on `staging` first.
  - I already created one PR as a result of this: https://github.com/NixOS/nixpkgs/pull/181431
- https://github.com/NixOS/nixpkgs/compare/master...stephank:nixpkgs:test/swift2 is the new Linux split build attempt.

So making good progress all in all, but more work than expected. 🙂
