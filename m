From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libroxml: init at 2.3.0 and osm2xmap: init at 2.0 c1f7b68
Date: Tue, 17 Oct 2017 22:29:44 +0000
Message-ID: <30068.rc145274206@nixpkgs.nixlore.dev>
In-Reply-To: <30068.rc145248762@nixpkgs.nixlore.dev>
References: <30068@nixpkgs.nixlore.dev> <30068.rc145248762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30068#discussion_r145274206
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/osm2xmap/default.nix b/pkgs/applications/misc/osm2xmap/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  makeFlags = [
> +    "GIT_VERSION=$(version)"
> +    "GIT_TIMESTAMP="
> +    "SHAREDIR=$(out)/share"
> +    "INSTALL_BINDIR=$(out)/bin"
> +    "INSTALL_BINDIR=$(out)/share/man/man1"
> +    "INSTALL_SHAREDIR=$(out)/share"

This broke the build. `osm2xmap` is not available anymore after these changes.
