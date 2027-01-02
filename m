From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mold: 3.0.0 -> 3.1.0, add Darwin support
Date: Sat, 02 Jan 2027 10:31:53 +0000
Message-ID: <609808.rc5121942496@nixpkgs.nixlore.dev>
In-Reply-To: <609808.patch.0dcb03308c2a@nixpkgs.nixlore.dev>
References: <609808@nixpkgs.nixlore.dev> <609808.patch.0dcb03308c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609808#discussion_r5121942496
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mold-unwrapped/package.nix b/pkgs/by-name/mo/mold-unwrapped/package.nix
> @@ -57,24 +58,32 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +            exe = lib.getExe helloMold;
> +            # mold records its name in .comment (ELF) or its tool ID in LC_BUILD_VERSION (Mach-O).
> +            command =
> +              if isDarwin then
> +                "$OBJDUMP --macho --non-verbose --private-headers ${exe}"
> +              else
> +                "$READELF -p .comment ${exe}";
> +            marker = if isDarwin then "tool 54321" else "mold";

Why `tool 54321`? This needs a comment.
