From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sun, 06 Jun 2021 00:09:28 +0000
Message-ID: <59999.rc646051507@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.076a4b662cd7@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.076a4b662cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r646051507
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/swt/default.nix b/pkgs/development/libraries/java/swt/default.nix
> @@ -1,73 +1,124 @@
> [...]
> +    s/\$(WEBKIT_LIB) \$(WEBKIT_OBJECTS)$/\0 `pkg-config --libs glib-2.0`/g
> +  ''); in ''
> +    declare -a makefiles=(./*.mak)
> +    sed -i -f ${makefile-sed} "''${makefiles[@]}"
> +    sed -i -e 's/ = `\([^`]\+\)`/ := $(shell \1)/' \
> +      -e 's/`\([^`]\+\)`/$(shell \1)/' \
> +      "''${makefiles[@]}"
> +  '';

This monster needs more comments explaining what is done.
