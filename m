From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specify Version of Package in Build Inputs
Date: Tue, 06 Mar 2018 11:37:22 +0000
Message-ID: <36266.c370753857@nixpkgs.nixlore.dev>
In-Reply-To: <36266@nixpkgs.nixlore.dev>
References: <36266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36266#issuecomment-370753857
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is common request from newcomers. "You say, you can handle multiple versions of same packages, then provide me version XXX for package YYY"

Which later translates to: "Hell, why it's so complicated to get a package version I want, given multiple simultaneous versions for a package is a core feature of Nix?"

What can we do for such requests?

--------

Better docs
====
Improve docs for this kind of requests. I see the following topics should be added/improved:
- how to find package version -> nixpkgs checkout mapping. This is harder then `git log --oneline YYY | grep XXX`, because some versions may be skipped, and user may want some closest available version 
- importing older nixpkgs-channels checkout. This is sane in sense that we get old package with dependencies that were up-to-date in that time, so less chances that package would be broken because of deps. It imposes problems, like
   a) slower evaluation
   b) extra checkout of nixpkgs in store, disk space/inode usage
   c) use of IFD (import from derivation)
   d) the rev doesn't contain semantic notes, so it's impossible to eye-check Nix code to understand which version of package is requested.
   e) deps are NOT updated. This is often wanted, but counter-intuitive for `apt-get` users. If user wants old package with newer deps, they should be pointed to another part of doc
- copy-paste of expression from nixpkgs repo to local, and use of `callPackage` there. The problems are
   a) deps are updated, which may break the package
   b) some packages are defined in multiple files, so copy-pasting from GitHub website becomes problem
   c) probably need use of overlays
- `overrideAttrs`: replace `src` with an old one, hoping that newer build expression will work for old `src`. Problems:
  a) sometimes works, sometimes doesn't
  b) the algorithm to find correct `src` should be described (refer to one of previous methods and show how `sha256` should be computed). 
  c) overriding `src` isn't sufficient. Why? The package will contain package version for original `src`, because derivation attrs do not form a fixpoint. So all attrs that refer to `name` internally should be overriden too. This requires package expression inspection
- also, methods to get *newer* version should be described. We have some tools for such stuff:
  a) nix-update-source
  b) ? I think there are more

Better support
=====

What if there existed a function `.overrideVersion`? Here is proposed API:
```
/* Try to get specified version of a package

If package version not found, it will print an error and closest available version.
*/
overrideVersion = {
  # desired package version
  version
  # whether to fetch original dependecies for an old version. Actually, corresponds
  # to "pin nixpkgs" way of fetching a package expression. When false, next parameter
  # differentiates method further
, originalDependencies ? true
  # whether to fetch original package expression. If originalDependencies == false,
  # corresponds to fetch single expression method. If set to false, uses .overrideAttrs
  # and optimistically assumes that only src, name and version should be changed
, originalExpression ? true
}: ...
```
Internally it should use a "package" -> "version" -> "checkout" mapping. Sort of index.
Because `.overrideVersion` most likely requires IFD, it is possible to build index 
locally, but maybe it's possible to build it centralized each month and distribute as
package. Because the index should be written in Nix (or JSON), we still have to IFD, but we may use IFD from Nix2, which allows to specify output hash and thus will be a good reproducible citizen.
