From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: addExtraLibrary, addExtraLibraries does not preserve haskell's .env derivation
Date: Tue, 19 Jul 2016 21:00:41 +0000
Message-ID: <14127.c233764174@nixpkgs.nixlore.dev>
In-Reply-To: <14127@nixpkgs.nixlore.dev>
References: <14127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14127#issuecomment-233764174
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @peti, sorry I think you misunderstood the issue. This is not a "rebuild" problem, the problem is with the closure provided by `.env`.

Let me try a to restate it more clearly: My understanding is that `drv.env` will only build the dependencies for `drv`, not the build target itself. However, from what I remember about this issue, `(pkgs.haskell.lib.addExtraLibrary haskellPackages.foreign-store drv).env` doesn't build only the dependencies, it seems to build the build target for the derivation as well (in other words `.env` no longer appears to have any effect).

EDIT: After looking at the definition of `addExtraLibraries` again I can't see what could possibly have caused it. I've been using `overrideCabal` manually for some time and it's been working fine, so perhaps better not to reopen this. I'll report if I encounter it again.
