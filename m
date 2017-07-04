From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maxx: init at 1.1.0
Date: Tue, 04 Jul 2017 10:16:45 +0000
Message-ID: <27096.rc125439305@nixpkgs.nixlore.dev>
In-Reply-To: <27096.patch.15ae2cbeea34@nixpkgs.nixlore.dev>
References: <27096@nixpkgs.nixlore.dev> <27096.patch.15ae2cbeea34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27096#discussion_r125439305
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/maxx/default.nix b/pkgs/desktops/maxx/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    while IFS= read -r -d $'\0' i; do
> +      if ! isELF "$i"; then continue; fi
> +      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$i" || true
> +      patchelf --set-rpath "${stdenv.lib.makeLibraryPath deps}" "$i"
> +    done < <(find "." -type f -print0)
> +
> +    substituteInPlace bin/adminterm \
> +      --replace /bin/bash /bin/sh

bash and sh are programs which interpret different languages, so you are potentially introducing a bug here. 

If the upstream program is really a sh program, then you should use ${stdenv.shell}, and inform upstream to fix their system.
