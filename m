From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: cross-compilation adds native bash to the closure
Date: Thu, 27 Feb 2020 04:06:32 +0000
Message-ID: <81153.c591769298@nixpkgs.nixlore.dev>
In-Reply-To: <81153@nixpkgs.nixlore.dev>
References: <81153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81153#issuecomment-591769298
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thus my suggestion of the temporary hack until cross-compiling works for what is currently the unstable version of nix (i.e. nixUnstable in nixpkgs)

Yeah, I think we should provide some working nix in nixpkgs. If the `substitute --substForVar` hack works, would you be up for adding a PR for it? This might also be useful to backport to 20.03 (cc @worldofpeace )

> Further out, config.nix in nix HEAD no longer has paths in it, so this issue should go away. (It won't cross-compile to armv7l right now because rust throws a linker error when trying to build a cross-compile, but that's a separate issue).

`nixUnstable` also doesn't cross-compile for aarch64 due to said linker error. Is there an upstream bug tracking that?
