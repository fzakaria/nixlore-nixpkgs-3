From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Wed, 27 Dec 2017 21:44:11 +0000
Message-ID: <26805.c354182128@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-354182128
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel thanks so much!

> kservice depends on `bison` and `flex`. Once these were runtime dependencies, but now they are only build dependencies; they should be `nativeBuildInputs`.

mm are you saying they shouldn't be propagated, then? Stuff that (at run time) uses kservice no longer needs them at build time?

> ki18n depends on gettext and Python at runtime. Again, ki18n only runs during the build...

Oh huh, that's what I originally thought, but then it didn't seem to produce any binaries, so I assumed it was just the runtime library? It's a `buildInput` today in most place, fwiw.

> kdoctools depends on Perl at runtime, but the build system insists that native-Perl be available. Also kdoctools only runs during the build; if we are cross-compiling, that means it needs native-Perl at runtime not cross-Perl, so I think this needs to be a `propagatedNativeBuildInput`.

> This statement does not make sense to me. Since kdoctools is used only as a build dependency, surely its runtime dependencies are native?

I agree. Previously, one had to put perl in `propagatedNativeBuildInputs` to make sure its always native, but the `propagatedBuildInput` of a `nativeBuildInput` of a cross derivation will be native. Conversely, a `propagatedNativeBuildInput` now will only take affect if `kdoctools` is used as a run-time dep, which it never is.
