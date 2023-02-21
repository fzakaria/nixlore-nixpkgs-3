From: "zopsicle" <zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Tue, 21 Feb 2023 23:50:25 +0000
Message-ID: <79303.c1439238118@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-1439238118
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nixpkgs should assume that if you add packages to buildInputs you want them available to the compiler.

Nixpkgs is not only used for packaging software for Nixpkgs, it is also used for obtaining development environments with nix-shell, for developing software that might be used on non-Nix platforms. In this case, the compiler implicitly finding headers due to `-isystem` flags in `NIX_CFLAGS_COMPILE` can mask a poorly configured build system (such as a `find_package` call missing in CMakeLists.txt). In fact, in the case of nix-shell (apart from the other use case of nix-shell that is debugging Nixpkgs packages), poorly configured build systems _should_ cause the build to fail, instead of Nixpkgs “helpfully” inserting workarounds for such misconfigurations, so that the developer can notice and correct them.
