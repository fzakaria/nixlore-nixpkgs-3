From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odin4: init at 7.3.1
Date: Sat, 28 Nov 2026 02:37:30 +0000
Message-ID: <593936.rc4725089563@nixpkgs.nixlore.dev>
In-Reply-To: <593936.patch.54260b3bb238@nixpkgs.nixlore.dev>
References: <593936@nixpkgs.nixlore.dev> <593936.patch.54260b3bb238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593936#discussion_r4725089563
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128023730.qowFXjJT9M2fDltV96lSB77mZBC7DBQtUxZPiN_dAa0@z>

> diff --git a/pkgs/by-name/od/odin4/package.nix b/pkgs/by-name/od/odin4/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    cp -v ${finalAttrs.pname}-gui $out/bin
> +    cp -v ${finalAttrs.src}/udev/60-${finalAttrs.pname}.rules $out/lib/udev/rules.d
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    wrapQtApp $out/bin/odin4-gui

You need to add the don't wrap qt apps attr; see

https://ryantm.github.io/nixpkgs/languages-frameworks/qt/
