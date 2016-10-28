From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] top-level: Preserve config and other arguments when recurring, while preventing information leak
Date: Fri, 28 Oct 2016 04:26:08 +0000
Message-ID: <19940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19940
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current there is a few times that nixpkgs recurs, and when it does config/etc is discarded which seems...wrong. Additionally, we take advantage of the separation of the pure and impure generation of default nixpkgs arguments: only the pure generation is repeated on recur.

At the same time, this means that `all-packages.nix` and `stdenv.nix` need not more but *less* arguments, because some were just used when recurring and `mkPackages` will close over those instead. This prevents people from accidentally inspecting those arguments complicating the fixpoint. [`mkPackages` should have a bad smell, we don't the same things to happen without the odor.]

This is part of my https://github.com/NixOS/nixpkgs/pull/15043, and also part of #18386 

This entire patch is fairly small, but is again broken up into _puny_ commits for easy reviewing.

CC @DavidEGrayson because the patch overlaps with your first commit
CC @zimbatm because you've helped me merge that PR piece-by-piece before :D

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19940
base-commit: 64a3317889e18776ac6ad97a7723d795e10a94ed
