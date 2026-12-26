From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] substitute: enable strictDeps, structuredAttrs, clean up
Date: Sat, 26 Dec 2026 12:34:50 +0000
Message-ID: <593818.rc5060510509@nixpkgs.nixlore.dev>
In-Reply-To: <593818.patch.38c01f32eb2d@nixpkgs.nixlore.dev>
References: <593818@nixpkgs.nixlore.dev> <593818.patch.38c01f32eb2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593818#discussion_r5060510509
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
> @@ -71,17 +71,20 @@ in
> [...]
> -              "${systemd}"
> -              "${pkgs.symlinkJoin {
> -                name = "systemd";
> -                paths = [ systemd ];
> -              }}"
> -            ];
> -          };
> +          pkgs.runCommand "50-coredump.conf"

Why can we not use `pkgs.substitute` here and set `substitutions` as this did before? Reading the release note change and then this diff I don't understand why it needs to be changed here.
