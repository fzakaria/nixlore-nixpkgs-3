From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] writeC: fix finding of libraries
Date: Sun, 21 Apr 2019 21:41:28 +0000
Message-ID: <59964.rc277182672@nixpkgs.nixlore.dev>
In-Reply-To: <59964.rc277182215@nixpkgs.nixlore.dev>
References: <59964@nixpkgs.nixlore.dev> <59964.rc277182215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59964#discussion_r277182672
X-GitHub-Login: lassulus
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

ah cool!
since this is a backport I will open a new PR with the suggested changes?
