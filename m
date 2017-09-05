From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages uses dependencies from wrong package set
Date: Tue, 05 Sep 2017 11:05:37 +0000
Message-ID: <27083.c327143854@nixpkgs.nixlore.dev>
In-Reply-To: <27083@nixpkgs.nixlore.dev>
References: <27083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27083#issuecomment-327143854
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both of your options have very non-nix semantics. From nix point of view
in both cases you want `buildEnv` to override package deps when the same
package gets two versions.

This is impossible. Example

> - Package A in melpa depends on package B.
> - Package C in stable also depends on package B.

but both A and C refer to some files (e.g. a binary) in their respective
versions of B by /nix/store path. Do you expect `buildEnv` to patch
A and C to refer to the single version of B?

The only reasonable way to fix such a case is to override it by hand and
make nix rebuild the expression.

That said, I think that if we switch to "package from the same set
first" approach and make `emacsWithPackages` fail when it has two
versions of the same package, we might end up with a better overall
usability (users will need to do less overrides) than now.

This is the second or third issue on the subject. I think that going
"same set" will remove the element of surprise that prompts opening of
these issues.
