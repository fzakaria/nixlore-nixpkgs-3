From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scopes: init
Date: Fri, 10 May 2019 19:46:38 +0000
Message-ID: <61209.rc283020282@nixpkgs.nixlore.dev>
In-Reply-To: <61209.patch.4c01df68b630@nixpkgs.nixlore.dev>
References: <61209@nixpkgs.nixlore.dev> <61209.patch.4c01df68b630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61209#discussion_r283020282
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scopes/default.nix b/pkgs/development/compilers/scopes/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      --replace 'scopes_clang_include_dir = format' 'scopes_clang_include_dir = "${clang-hdrs}"; // format' \
> +      --replace 'scopes_include_dir = format' 'scopes_include_dir = "${libc-hdrs}"; // format'
> +  '' + stdenv.lib.optionalString stdenv.isDarwin ''
> +    sed -i "s^#include <limits.h>^#include <inttypes.h>\n#include <limits.h>^g" src/cache.cpp
> +    substituteInPlace src/cache.cpp --replace ', SCOPES_KEY16_FORMAT' ', "%016" PRIx64'
> +  '';
> +  configurePhase = ''
> +    genie gmake

Perhaps `genie` should have a `setupHook`?
