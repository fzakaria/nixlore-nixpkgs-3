From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging Swift
Date: Fri, 04 Dec 2015 17:53:25 +0000
Message-ID: <11463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11463
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [spent a little time](https://gist.github.com/jb55/cfe98b39cc64a473fd93) on this last night, thought I'd write down some of the things that need to get done.

Swift uses it's own custom llvmPackages. I initially tried to do the naive thing and download all the [apple/swift-{llvm,clang,...}](https://github.com/apple/swift#getting-sources-for-swift-and-related-projects)  sources and let their build script do it's thing. The problem with that is, their build script attempts to symlink clang into the llvm folder, which was a no go.

Alternatively we could make a llvmPackages_swift and see if that works, I haven't looked into that yet.

I'm sure one of you nix ninjas can figure this out quicker than I can, I thought I'd open this issue to prevent double work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11463
