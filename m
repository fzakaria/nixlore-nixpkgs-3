From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: append install_rpath via patchelf
Date: Thu, 09 Nov 2017 11:51:36 +0000
Message-ID: <31436.rc149940889@nixpkgs.nixlore.dev>
In-Reply-To: <31436.patch.aebc2b8911ba@nixpkgs.nixlore.dev>
References: <31436@nixpkgs.nixlore.dev> <31436.patch.aebc2b8911ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31436#discussion_r149940889
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
> @@ -20,3 +20,13 @@ if [ -z "$dontUseMesonConfigure" -a -z "$configurePhase" ]; then
> [...]
>      configurePhase=mesonConfigurePhase
>  fi
> +
> +mesonPreFixupPhase() {
> +    for f in $(find . -name .nix-dont-strip); do
> +	echo "Found $f, setting dontStrip"
> +	export dontStrip=1
> +	rm $f

indentation mismatch (tabs vs spaces)
