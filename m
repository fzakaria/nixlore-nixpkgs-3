From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMAKE_INSTALL_DOCDIR set incorrectly without multiple outputs
Date: Wed, 11 Mar 2020 07:54:40 +0000
Message-ID: <82304.c597492376@nixpkgs.nixlore.dev>
In-Reply-To: <82304@nixpkgs.nixlore.dev>
References: <82304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82304#issuecomment-597492376
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The issue would actually be that, since this package sets `pname` instead of `name`, `shareDocName` is falling back to an empty string.~~ **Edit:** `mkDerivation` creates `name` as well since it is actually needed by `derivation` construct.

Though here `_multioutConfig` does not even run since the CMake setup hook makes it return immediately:

https://github.com/NixOS/nixpkgs/blob/6bba9428d999c29832108622ef24efccc7f28632/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L118
https://github.com/NixOS/nixpkgs/blob/6bba9428d999c29832108622ef24efccc7f28632/pkgs/build-support/setup-hooks/multiple-outputs.sh#L50
