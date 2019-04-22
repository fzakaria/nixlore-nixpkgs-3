From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeC: fix finding of libraries
Date: Mon, 22 Apr 2019 21:16:24 +0000
Message-ID: <56203.rc277440449@nixpkgs.nixlore.dev>
In-Reply-To: <56203.patch.b1d2c2330f5c@nixpkgs.nixlore.dev>
References: <56203@nixpkgs.nixlore.dev> <56203.patch.b1d2c2330f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56203#discussion_r277440449
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -94,8 +94,8 @@ rec {
>          ]}
>          gcc \
>              ${optionalString (libraries != [])
> -              "$(pkgs.pkgconfig}/bin/pkg-config --cflags --libs ${
> -                concatMapStringsSep " " (lib: escapeShellArg (builtins.parseDrvName lib.name).name) (libraries)
> +              "$(pkg-config --cflags --libs ${
> +                concatMapStringsSep " " (pkg: "$(find ${escapeShellArg pkg}/lib/pkgsconfig -name \*.pc -exec basename {} \;)") libraries

Should this not be `pkgconfig` instead of `pkgsconfig`?
