From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 21 Aug 2017 17:15:25 +0000
Message-ID: <26805.c323802017@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-323802017
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @periklis, thanks for checking those out!

> - By adding `preNativeInputs` we have a parameter to define the buildsystem's cc and binutils

Well in the new version I've added `depsBuildBuild`, which as you say would be deps than run on the build platform and emit code for the build platform, and replaces `preNativeInputs`. I've also added `depsBuildTarget`, which would be deps that run on the build platform but emit code for the target platform.

`nativeBuildInputs` would be renamed `depsBuildHost` to match that naming scheme---for packages that don't care about the target platform any would do, but `target = host + 1` seems to be sane default.

> - By adding __targetInputs we have a parameter to separate true target dependencies from true host dependencies

Exactly. The target platform is even more irrelevant here, but under the principle that the target platform is always the same or "after" the host platform, that just leaves `target->target` as the only sane combination.

> However, am i missing the separation of hostPlatform and targetPlatform inside stdenv/cross/default.nix

I'm not quite sure what you are asking, but I think the answer is in `pkgs/stdenv/generic/make-derivation.nix` along with `pkgs/top-level/splice.nix`. See how they work together to get the correct version of each dep.
