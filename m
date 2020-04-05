From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A possible bug with setting flags for Haskell packages
Date: Sun, 05 Apr 2020 10:52:39 +0000
Message-ID: <84337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84337
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Here I enabled the `dev` flag:

https://github.com/tweag/ormolu/blob/master/default.nix#L18

I know for a fact that current `master` must fail with this flag because there are warnings and it sets `-Werror`. I confirmed it by building the package with stack and Cabal locally. Now if we look at the logs:

https://buildkite.com/tweag-1/ormolu/builds/34#cccf6dbf-960c-4dde-974c-3c3a3a685d76/14-64

It says: `Flags chosen: dev=True` and yet the build succeeds!

What is going on with it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84337
