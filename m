From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell builder behaves oddly for packages with multiple libraries
Date: Wed, 27 Dec 2017 21:34:47 +0000
Message-ID: <33114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33114
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/blob/635c10140fc276469a905e2750ff9a260da52c1a/pkgs/development/haskell-modules/generic-builder.nix#L319

The library I built for this was haddock-library-1.4.4 using GHC 8.2. I don't know how many packages this applies to, but the builder appears to be assuming that `./Setup register --gen-pkg-config=$path` will always generate a *file* at `$path`, whereas if the package exposes multiple libraries (as haddock-library does), it will generate a *directory* containing multiple conf files.

I'm reasonably sure that the multiple libraries is the cause of this issue, as previous versions of haddock-library appear to just contain attoparsec's source code in the same source tree as the Haddock code.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33114
