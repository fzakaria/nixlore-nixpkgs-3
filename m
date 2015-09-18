From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra builds Julia for the wrong architecture
Date: Fri, 18 Sep 2015 16:28:58 +0000
Message-ID: <9921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9921
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Julia _claims_ that the default options result in a generic build, but the latest Hydra build won't run on my machine. It dies with the error

```
Target architecture mismatch. Please delete or regenerate sys.{so,dll,dylib}.
```

The problem begins with 02fc4551f5d1eeb657cddea4658eb4212518311c, which lets Julia automatically detect the architecture instead of specifying a generic one. I think the Julia documentation really means, the default _binary_ is a generic build.

@abbradar I am reverting this commit and removing `i686-linux` from the build platforms. To properly fix the build error on i686, we need to figure out how to pass the correct architecture to Julia's LLVM build. Or, better yet, use the existing LLVM 3.3 build + Julia's LLVM 3.3 patch to build a just-for-Julia LLVM within Nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9921
