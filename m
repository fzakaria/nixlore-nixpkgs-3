From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Wed, 22 Dec 2021 18:52:29 +0000
Message-ID: <21751.c999793214@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-999793214
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, exactly, `CC_FOR_BUILD` is not set on the corresponding `nix develop` shell, since the derivation didn't have the native compiler in `depsBuildBuild`. Arguably this is a problem with the derivation, since `depsBuildBuild` should be set if the build will require something that is definitely a native compiler. But the fact that post-https://github.com/autoconf-archive/autoconf-archive/pull/207 autoconf finds the prefixed (and unwrapped) version automatically on a native build and then fails to generate executables with it leads to very confusing error messages, especially since things work fine on x86_64 (autoconf guesses the wrong prefix there) but fail on aarch64.
