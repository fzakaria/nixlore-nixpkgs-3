From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia: init at 2.1_beta5
Date: Fri, 04 Oct 2019 22:31:35 +0000
Message-ID: <70389.rc331707288@nixpkgs.nixlore.dev>
In-Reply-To: <70389@nixpkgs.nixlore.dev>
References: <70389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70389#discussion_r331707288
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/essentia/default.nix b/pkgs/development/libraries/essentia/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +# This one is not listed in upstream's instructions but it seems to be a
> +# requirement since the build fails with the error:
> +# [290/290] Linking build/src/libessentia.so
> +# /nix/store/cl1i6bfqnx48ipakj4px7pb1babzs23j-binutils-2.31.1/bin/ld: cannot find -lQtCore
> +# Probably because gaia which depends on qt4
> +, qt4
> +, wafHook
> +, pythonSupport ? true

Given that you also expose this via `pythonPackages`, doesn't it make sense to set this to `false` instead, so that Python support is left out when not explicitly using `pythonPackages.essentia`?
