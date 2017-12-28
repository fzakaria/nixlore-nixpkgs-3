From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Thu, 28 Dec 2017 12:59:41 +0000
Message-ID: <26805.c354284800@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-354284800
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are you saying they shouldn't be propagated, then?

Yes, `kservice` need not propagate `bison` or `flex` anymore.

> Oh huh, that's what I originally thought, but then it didn't seem to produce any binaries, so I assumed it was just the runtime library? It's a buildInput today in most place, fwiw.

There's a Python script that CMake needs to run during build for any package that depends on `ki18n`. Actually, I think we just need `python` in `propagatedNativeBuildInputs` for that to work.

> Previously, one had to put perl in propagatedNativeBuildInputs to make sure its always native, but the propagatedBuildInput of a nativeBuildInput of a cross derivation will be native. Conversely, a propagatedNativeBuildInput now will only take affect if kdoctools is used as a run-time dep, which it never is.

For the purposes of cross-building the other KDE packages, I agree it does not matter if these dependencies of `kdoctools` are `propagatedBuildInputs` or `propagatedNativeBuildInputs`, but this is an accident of how it is used. If someone were to try cross-building `kdoctools` (for whatever reason) then those dependencies would need to be `propagatedNativeBuildInputs` or the build would fail.
