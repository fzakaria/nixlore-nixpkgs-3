From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding `xcodebuild` to stdenv on Darwin?
Date: Thu, 07 Nov 2013 10:28:26 +0000
Message-ID: <1183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1183
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Over the course of debugging issue #1157, it has come to my attention that our stdenv on Darwin does not have the `xcodebuild`. Should we add that utility to the list of native binaries available is stdenv, i.e. by adding it to `pkgs/build-support/native-darwin-cctools-wrapper/default.nix`?

On one hand, the lack of this utility seems to cause trouble, because builds cannot determine that their xcode environment is recent enough to support certain features (that we would like to have).

On the other hand, giving that information to our builds has the potential to generate impurities, because a build running on a recent MacOS X 10.9 might introduce features into the binary that an older MacOS X 10.5 cannot handle.

Is there a good way to deal with this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1183
