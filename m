From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeC: fix finding of libraries
Date: Tue, 23 Apr 2019 09:50:06 +0000
Message-ID: <56203.rc277599000@nixpkgs.nixlore.dev>
In-Reply-To: <56203.rc277440449@nixpkgs.nixlore.dev>
References: <56203@nixpkgs.nixlore.dev> <56203.rc277440449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56203#discussion_r277599000
X-GitHub-Login: Mic92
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

You can use this one for testing: https://wiki.archlinux.org/index.php/Desktop_notifications#C
Only needs `glib` in buildInputs.
