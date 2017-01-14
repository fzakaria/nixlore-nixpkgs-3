From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 01:20:52 +0000
Message-ID: <21268.rc96103328@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96101081@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96101081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96103328
X-GitHub-Login: Ericson2314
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

Not formally, but it seems bad.... :(. I suppose I could stop doing it in the non-cross case (where I just did it for consistency) and then it wouldn't be so bad.
