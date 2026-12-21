From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: pass LDFLAGS_EX_BE for all cross builds
Date: Mon, 21 Dec 2026 19:07:30 +0000
Message-ID: <605270.rc5006462283@nixpkgs.nixlore.dev>
In-Reply-To: <605270.patch.2ba5d0bd1058@nixpkgs.nixlore.dev>
References: <605270@nixpkgs.nixlore.dev> <605270.patch.2ba5d0bd1058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605270#discussion_r5006462283
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221190730.aPxfXBXaejaMp6Oq7Wvz_djJBn-w9bzyJCrBpZfOO3s@z>

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -338,9 +338,7 @@ stdenv'.mkDerivation (finalAttrs: {
>      ++
>        lib.optionals
>          (
> -          (!stdenv'.hostPlatform.isDarwin)
> -          && (!(stdenv'.buildPlatform.canExecute stdenv.hostPlatform))
> -          && atLeast "16"
> +          (!stdenv'.hostPlatform.isDarwin) && (stdenv'.buildPlatform != stdenv'.hostPlatform) && atLeast "16"

Thanks for fixing the subtle `stdenv` / `stdenv'` thing.

Instead of `!=`, we should use `lib.systems.equals`. I will push the change in a minute.
