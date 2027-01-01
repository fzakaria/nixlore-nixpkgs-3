From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamb: install bundled themes
Date: Fri, 01 Jan 2027 18:07:53 +0000
Message-ID: <578820.rc5118115716@nixpkgs.nixlore.dev>
In-Reply-To: <578820.rc4422248717@nixpkgs.nixlore.dev>
References: <578820@nixpkgs.nixlore.dev> <578820.rc4422248717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578820#discussion_r5118115716
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/iamb/package.nix b/pkgs/by-name/ia/iamb/package.nix
> @@ -24,13 +25,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      install -D $src/docs/iamb.metainfo.xml $out/share/appdata/chat.iamb.iamb.appdata.xml
>      install -D $src/iamb.desktop -t $out/share/applications
> +    install -Dm644 $src/themes/*.toml -t $out/share/iamb/themes
> +
> +    # iamb finds its themes only in $XDG_DATA_DIRS/iamb/themes, and neither nix-shell,
> +    # macOS nor NixOS profiles (share/iamb is not in pathsToLink) put them there
> +    wrapProgram $out/bin/iamb --suffix XDG_DATA_DIRS : $out/share
>    '';

Still relevant if you don't mind
