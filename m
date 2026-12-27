From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] substitute: enable strictDeps, structuredAttrs, clean up
Date: Sun, 27 Dec 2026 19:11:44 +0000
Message-ID: <593818.rc5068004325@nixpkgs.nixlore.dev>
In-Reply-To: <593818.rc5060510509@nixpkgs.nixlore.dev>
References: <593818@nixpkgs.nixlore.dev> <593818.rc5060510509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593818#discussion_r5068004325
X-GitHub-Login: nikstur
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

Why don't we just remove pkgs.subsitutions all together then? Could you also add some motivation why you think this change is important?
