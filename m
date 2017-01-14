From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 00:45:44 +0000
Message-ID: <21268.rc96101081@nixpkgs.nixlore.dev>
In-Reply-To: <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96101081
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -0,0 +1,76 @@
> [...]
> +  # obtained `pkgs` or `buildPackages` and their `xorg` package sets. Use
> +  # `newScope' for sets of packages in `pkgs' (see e.g. `gnome' below).
> +  callPackage = pkgs.newScope {};
> +
> +  callPackages = lib.callPackagesWith splicedPackages;
> +
> +  newScope = extra: lib.callPackageWith (splicedPackages // extra);
> +}

I've only glanced through this file, I'll trust you that it works :smile: Have you done any performance profiling?
