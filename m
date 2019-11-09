From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: add support for armv7l targets
Date: Sat, 09 Nov 2019 00:46:10 +0000
Message-ID: <72480.rc344417274@nixpkgs.nixlore.dev>
In-Reply-To: <72480.r314525438@nixpkgs.nixlore.dev>
References: <72480@nixpkgs.nixlore.dev> <72480.r314525438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72480#discussion_r344417274
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
> @@ -1,5 +1,21 @@
> [...]
> +    "m_mmp_bad_csum"
> +    "m_mmp_bad_magic"
> +    "t_mmp_1on"
> +    "t_mmp_2off"
> +  ] ++
> +    # Remove a test that fails on 32bit ARMv7 architectures
> +    # https://github.com/NixOS/nixpkgs/issues/72473
> +    (lib.optional (stdenv.hostPlatform.parsed.cpu.name == "armv7l") "m_hugefile");

This test passes on all my armv7l NixOS systems. There must be something specific to Raspbian that causes it to fail. You should mention that so that someone in the future doesn't remove it thinking the problem was fixed because they only tested it on NixOS.
