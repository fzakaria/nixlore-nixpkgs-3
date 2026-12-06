From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Sun, 06 Dec 2026 21:43:32 +0000
Message-ID: <598263.rc4819006064@nixpkgs.nixlore.dev>
In-Reply-To: <598263.patch.7c81d36df832@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev> <598263.patch.7c81d36df832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263#discussion_r4819006064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206214332._NtGur9dib2juZD0c05w5FoliK582M-2IV3bmk3L-JQ@z>

> diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
> @@ -2,137 +2,277 @@
> [...]
> -
> -    sed -i '1i #!${pythonEnv.interpreter}' $out/bin/fido2-manage-gui
> -  ''
> -  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    substituteInPlace $out/bin/fido2-manage \
> -      --replace-fail "ggrep" "${gnugrep}/bin/grep"
> +  postInstall = ''
> +    install -Dm644 ${finalAttrs.src}/token2-piv-gui/src-tauri/icons/icon.png \

This would ignore changes done by other phases, please copy from a relative directory
