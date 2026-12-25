From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust platform: cross-compilation correct libs for build platform linking
Date: Fri, 25 Dec 2026 10:38:15 +0000
Message-ID: <592304.r6506740478@nixpkgs.nixlore.dev>
In-Reply-To: <592304@nixpkgs.nixlore.dev>
References: <592304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592304#pullrequestreview-6506740478
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this on `x86_64-linux`. Since staging is mostly uncached, I replayed f651db53c8 on top of master (f2560a618324) instead.

- `rustPlatform.cargoSetupHook.tests` builds, including the new `pkgConfig` and `pkgConfigCross` tests.
- `hydra-builder` builds natively and for `pkgsCross.aarch64-multiplatform` with its manual `env.HOST_PKG_CONFIG = "pkg-config";` removed.
- `pkgsCross.aarch64-multiplatform.stalwart_1` fails on master and builds with this PR, without any change to the package.

---

Nit, there is a typo in the last paragraph of the commit body and the usage of "host" mixes Cargo terminology with Nix and is confusing. I suggest this:
> This is to let cross-compilation that has an intermediary step of running a tool built for the build platform link against the correct libraries to run on the build platform.

Reviewed-by: ilkecan <ilkecan@users.noreply.github.com>
