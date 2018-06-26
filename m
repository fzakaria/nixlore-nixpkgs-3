From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin
Date: Tue, 26 Jun 2018 15:26:31 +0000
Message-ID: <42609.c400351270@nixpkgs.nixlore.dev>
In-Reply-To: <42609@nixpkgs.nixlore.dev>
References: <42609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42609#issuecomment-400351270
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never realised because it works on my machine, I just checked and it's because the path to xcrun is hardcoded here:

https://github.com/bazelbuild/bazel/blob/09222fac7c8851d26e44e087a6beb4ce2ed5dc39/scripts/bootstrap/compile.sh#L317

which isn't too bad since on macOS that should be there even if you don't have Xcode installed, though it might prompt you to install the Command Line Developer Tools for Xcode package.

Note that even the `xcodeenv` Nix derivation uses `/usr/bin/xcrun`:

https://github.com/uri-canva/nixpkgs/blob/7ceafa575a06880ad6d2e8328a4ec986bb7db1e0/pkgs/development/mobile/xcodeenv/xcodewrapper.nix#L11

so using it is unnecessary to make this work on macOS, and it still won't fix the build on hydra.
