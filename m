From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] patchShebangs and cross: what tools to use?
Date: Wed, 17 Jan 2018 14:17:01 +0000
Message-ID: <33956.c358317364@nixpkgs.nixlore.dev>
In-Reply-To: <33956@nixpkgs.nixlore.dev>
References: <33956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33956#issuecomment-358317364
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we add `/usr/bin/env` to the sandbox (https://github.com/NixOS/nix/issues/1205), reducing the need for patching shebangs of build scripts? Currently `patchShebangs` is used for build scripts in GNOME packages using meson a lot.

We could also add `patchShebangsToUseEnv` doing `s~.*/bin/(.*)~/usr/bin/env \1~` – that should fix the remaining broken build scripts. Though, ideally, we would send patches for this upstream.

`patchShebangs` could then remain for `host` platform.

Regarding the `target` platform, is that a real concern? I doubt there are many packages that generate target specific scripts and they can probably be handled manually.
