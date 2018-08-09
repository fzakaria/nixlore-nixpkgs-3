From: "zgrannan" <zgrannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] skypeforlinux: Add GSettings schemas
Date: Thu, 09 Aug 2018 10:04:46 +0000
Message-ID: <44652.c411706525@nixpkgs.nixlore.dev>
In-Reply-To: <44652@nixpkgs.nixlore.dev>
References: <44652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44652#issuecomment-411706525
X-GitHub-Login: zgrannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I tried adding `wrapGAppsHook` to `nativeBuildInputs` but the error still remained. It looks like the underlying reason is that `wrapGAppsHook` operates in the `fixup` phase, but the `skypeforlinux` executable is moved into `$out/bin` in `postFixup`, so it is never wrapped.

There are a couple ways I could see this being resolved:

1. Alllow passing an argument for extra executables to wrap in `wrapGAppsHook`
2. Extract the wrapping code in `wrap-gapps-hook.sh` to a seperate script, and call that from `postFixup` in this derivation
3. Ensure `skypeforlinux` is placed in `$out/bin` before the fixup phase (However I couldn't figure out a way to do this)

Or maybe there's some other simple way that I'm missing? I'd be happy to implement any option.
