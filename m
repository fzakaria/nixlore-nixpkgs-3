From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: Add libffi override
Date: Thu, 19 Sep 2019 16:40:49 +0000
Message-ID: <66417.rc326274564@nixpkgs.nixlore.dev>
In-Reply-To: <66417.patch.8f29000370b3@nixpkgs.nixlore.dev>
References: <66417@nixpkgs.nixlore.dev> <66417.patch.8f29000370b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66417#discussion_r326274564
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -72,6 +72,7 @@ in {
>    ncurses = super.ncurses.override {
>      enableStatic = true;
>    };
> +  libffi = super.libffi.overrideAttrs (old: { dontDisableStatic = true; });

This should not be necessary. ```makeStaticLibraries``` sets dontDisableStatic for you.
