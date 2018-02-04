From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lgi: Fix cairo bindings search path
Date: Sun, 04 Feb 2018 09:28:30 +0000
Message-ID: <34584.c362893394@nixpkgs.nixlore.dev>
In-Reply-To: <34584@nixpkgs.nixlore.dev>
References: <34584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34584#issuecomment-362893394
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and: If you prefer a simpler patch, it is sufficient to replace `cairo._module.cairo_version` with `module_gobject.cairo_version`, but this is technically wrong since this looks up `cairo_version` in `libcairo-gobject.so` and not `libcairo.so`, so this only works because `dlsym()` also finds symbols in dependent libraries.
