From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport rust 1.26 from master.
Date: Tue, 12 Jun 2018 23:01:44 +0000
Message-ID: <41903.rc194913992@nixpkgs.nixlore.dev>
In-Reply-To: <41903.rc194913602@nixpkgs.nixlore.dev>
References: <41903@nixpkgs.nixlore.dev> <41903.rc194913602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41903#discussion_r194913992
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1.26/binaryBuild.nix b/pkgs/development/compilers/rust/1.26/binaryBuild.nix
> @@ -0,0 +1,118 @@
> [...]
> +          install_name_tool -change /usr/lib/libresolv.9.dylib '${darwin.libresolv}/lib/libresolv.9.dylib' "$f"
> +        done
> +      ''}
> +
> +      # Do NOT, I repeat, DO NOT use `wrapProgram` on $out/bin/rustc
> +      # (or similar) here. It causes strange effects where rustc loads
> +      # the wrong libraries in a bootstrap-build causing failures that
> +      # are very hard to track dow. For details, see

Thanks, fixed in https://github.com/NixOS/nixpkgs/commit/afad9983e319be2a9c732f53a41cd092b548a0fd
