From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages uses dependencies from wrong package set
Date: Mon, 03 Jul 2017 11:37:21 +0000
Message-ID: <27083.c312623194@nixpkgs.nixlore.dev>
In-Reply-To: <27083@nixpkgs.nixlore.dev>
References: <27083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27083#issuecomment-312623194
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps @ttuegel will correct me, but unless you specifically specify that a package should come from a particular source, packages from `melpa-stable` take precedence over packages from `melpa`, and the only relationship between packages is based on the name---so you will always get the `melpa-stable` version (if there is one).

If you want the unstable `counsel` package, list it alongside `counsel-projectile` so it, too, will specifically be pulled from `melpa`.
