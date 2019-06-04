From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Tue, 04 Jun 2019 15:58:40 +0000
Message-ID: <9415.c498734194@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-498734194
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I eventually managed to get my AppImage "automatically" working on Ubuntu 18 using `patchelf`, `LD_LIBRARY_PATH`, and `LIBGL_DRIVERS_PATH` in a hacky [wrapper script](https://github.com/timjrd/OpenSpace.AppImage/blob/0f7a5c34b09a168294305647c22bc156c31f3335/default.nix#L36). It should be extendable to other distributions, although it's not very robust. [This helper script](https://github.com/timjrd/OpenSpace.AppImage/blob/master/broken-dlopen.hs) was very useful to find missing dlopened libraries.
