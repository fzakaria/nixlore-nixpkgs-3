From: "pedropombeiro" <pedropombeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimagekit: add some fixes
Date: Sat, 23 Mar 2019 09:54:21 +0000
Message-ID: <57591.rc268389146@nixpkgs.nixlore.dev>
In-Reply-To: <57591.rc268378206@nixpkgs.nixlore.dev>
References: <57591@nixpkgs.nixlore.dev> <57591.rc268378206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57591#discussion_r268389146
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimagekit/default.nix b/pkgs/tools/package-management/appimagekit/default.nix
> @@ -90,6 +94,16 @@ in stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  postInstall = ''
> +    cp "${squashfsTools}/bin/mksquashfs" "$out/lib/appimagekit/"
> +    cp "${desktop-file-utils}/bin/desktop-file-validate" "$out/bin"
> +
> +    mv $out/bin/appimagetool $out/bin/appimagetool-wrapped
> +    makeWrapper $out/bin/appimagetool-wrapped \

No good reason other than the fact that I wasn't aware of its existence yet ;-)
