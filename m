From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odin4: init at 7.3.1
Date: Sun, 13 Dec 2026 21:41:29 +0000
Message-ID: <593936.rc4906373429@nixpkgs.nixlore.dev>
In-Reply-To: <593936.patch.54260b3bb238@nixpkgs.nixlore.dev>
References: <593936@nixpkgs.nixlore.dev> <593936.patch.54260b3bb238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593936#discussion_r4906373429
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213214129.ACicsh9FUiaGTL0GYfslnMwra-rXMtytNvlXuQqTQyc@z>

> diff --git a/pkgs/by-name/od/odin4/package.nix b/pkgs/by-name/od/odin4/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin/ $out/lib/udev/rules.d
> +    cp -v ${finalAttrs.pname} $out/bin
> +    cp -v ${finalAttrs.pname}-gui $out/bin
> +    cp -v ${finalAttrs.src}/udev/60-${finalAttrs.pname}.rules $out/lib/udev/rules.d

This runs inside src; so we don’t need to use the final attrs src pattern
