From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Wed, 27 Dec 2017 17:11:51 +0000
Message-ID: <26805.c354144749@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-354144749
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ttuegel there's 3 propagatedNativeBuildInputs usages by KDE. I think they all should be propagatedBuildInputs instead can you confirm for me that those deps are run-time, not build-time deps?

`kservice` depends on `bison` and `flex`. Once these were runtime dependencies, but now they are only build dependencies; they should be `nativeBuildInputs`.

`kdoctools` depends on Perl at runtime, but the build system *insists* that native-Perl be available. Also `kdoctools` only runs during the build; if we are cross-compiling, that means it needs native-Perl at runtime not cross-Perl, so I think this needs to be a `propagatedNativeBuildInput.

`ki18n` depends on gettext and Python at runtime. Again, `ki18n` only runs during the build, so we want native packages during cross-compilation (and the build system insists on this). However, this case is complicated: packages that depend on `ki18n` also link to the shared library it provides; I think this means we need native-ki18n and cross-ki18n for every package that depends on it.

> I changed the kdoctools one already as that seemed very clear cut: Perl is a run-time dependency of kdoctools, but kdoctools should be almost exclusively used as a build-time dependency.

This statement does not make sense to me. Since `kdoctools` is used only as a build dependency, surely its runtime dependencies are native?
