From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: propagatedNativeBuildInputs does not propagate
Date: Wed, 03 Mar 2021 18:24:51 +0000
Message-ID: <64992.c789956000@nixpkgs.nixlore.dev>
In-Reply-To: <64992@nixpkgs.nixlore.dev>
References: <64992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64992#issuecomment-789956000
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this and I can confirm that `propagatedBuildInputs` works for my use case in hercules-ci-effects.
It also works with `strictDeps = true;` and the original issue has been resolved in https://github.com/NixOS/nixpkgs/commit/6b723642893fe946567db2df5a8b434514547486.

However, the documentation has the following example and says

`X <--propagatedNativeBuildInputs-- Y <--nativeBuildInputs-- Z`

> If instead, package Z has nativeBuildInputs = [Y], then Z will be built as if it included X in the depsBuildBuild of package Z, because of the sum of the two -1 host offsets.

and

> depsBuildBuild [...] Since these packages are able to be run at build-time, they are always added to the PATH

So I inferred that it would work, which it doesn't.

@Ericson2314 Did I misunderstand or is the documentation incorrect?

Perhaps this use case should be documented as an example of `propagatedBuildInputs` in the manual. Both my use case and the original one involve a package that bundles `nativeBuildInputs` by propagating them and both also define a setup hook script (although the setup script is not essential, it is does seem to form a pattern).
