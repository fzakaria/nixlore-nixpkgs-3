From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Mon, 06 Nov 2017 13:41:42 +0000
Message-ID: <30882.rc149080742@nixpkgs.nixlore.dev>
In-Reply-To: <30882.patch.cb7037078b80@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.patch.cb7037078b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r149080742
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -53,6 +53,14 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    # For some reason bfd ld doesn't search DT_RPATH when cross-compiling. It's
> +    # not clear why this behavior was decided upon but it has the unfortunate
> +    # consequence that the linker will fail to find transitive dependencies of
> +    # shared objects when cross-compiling. Consequently, we are forced to
> +    # override this behavior, forcing ld to search DT_RPATH even when
> +    # cross-compiling.
> +    ./always-search-rpath.patch

Same here, shouldn't this be a separate PR on top of #29396 ?
