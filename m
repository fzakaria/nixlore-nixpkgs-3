From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odin4: init at 7.6.0
Date: Mon, 28 Dec 2026 19:46:48 +0000
Message-ID: <593936.rc5078112127@nixpkgs.nixlore.dev>
In-Reply-To: <593936.rc4906373429@nixpkgs.nixlore.dev>
References: <593936@nixpkgs.nixlore.dev> <593936.rc4906373429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593936#discussion_r5078112127
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228194648.j-XShiNLK6g471-R-ilDicOvLmjFasH-5OcTS6DWPxA@z>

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

 using the $src is preferable I think
