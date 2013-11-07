From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Thu, 07 Nov 2013 10:22:54 +0000
Message-ID: <1157.c27951565@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27951565
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you can make `xcodebuild` available to the build by adding to the list of required native binaries in `pkgs/build-support/native-darwin-cctools-wrapper/default.nix`. Doing this will probably trigger massive re-builds, though; it's a fairly expensive change to make.

The `SplitObjs` option is a nice optimization that splits Haskell modules into one _.o object per function internally before building the corresponding lib_.a file. This means that the linker can link every function individually, instead of having to link the entire module. Having this enabled oftentimes results is significantly smaller binaries, so having that feature "unbroken" would certainly be worthwhile.
