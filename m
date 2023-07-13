From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 13 Jul 2023 20:24:43 +0000
Message-ID: <43795.c1634856093@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-1634856093
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

* New release of [`static-haskell-nix`](https://github.com/nh2/static-haskell-nix) on top of `nixos-23.05`. See [release details](https://github.com/nh2/static-haskell-nix/releases/tag/2023-07-13).
* Main PR: https://github.com/nh2/static-haskell-nix/pull/116
  * Lots of fixes upstreamed to nixpkgs
  * Better bazel / rules-haskell support (for and with help of @aherrmann and @jonathanlking)
  * Figured out a difficult GHC crash as part of that
* Improved README that explains relation to `pkgsStatic`
* Successfully builds `368` Stackage executables statically, fails on `28`.
  * That's **93% of Stackage executables!** *

---

`*` We don't aim for 100% because some need OpenGL and that's currently impossible.
