From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamemode: fix libgamemodeauto error, modernize
Date: Sun, 20 Dec 2026 22:38:02 +0000
Message-ID: <605087.rc4995373045@nixpkgs.nixlore.dev>
In-Reply-To: <605087.patch.532cd8be3c5c@nixpkgs.nixlore.dev>
References: <605087@nixpkgs.nixlore.dev> <605087.patch.532cd8be3c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605087#discussion_r4995373045
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamemode/package.nix b/pkgs/by-name/ga/gamemode/package.nix
> @@ -2,25 +2,31 @@
> [...]
> +  ninja,
>    nix-update-script,
> +  pkg-config,
> +  pkgsi686Linux,
> +  procps,
> +  systemdLibs,
> +  testers,
> +  versionCheckHook,

nit: I intentionally order params by use-order, not alphabetically. I would prefer to keep it that way.
