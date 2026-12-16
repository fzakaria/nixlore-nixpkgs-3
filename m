From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins: remove redundant `LINUX_PORTABLE` flag
Date: Wed, 16 Dec 2026 09:14:17 +0000
Message-ID: <603087.rc4943306715@nixpkgs.nixlore.dev>
In-Reply-To: <603087.rc4943175431@nixpkgs.nixlore.dev>
References: <603087@nixpkgs.nixlore.dev> <603087.rc4943175431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603087#discussion_r4943306715
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216091417.DNBZMkYzFHOnKhblGf4Rn7YrnKOJ5WGLSsFjyxoj-KY@z>

> diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-scene-as-transition/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-scene-as-transition/package.nix
> @@ -24,9 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ obs-studio ];
>  
> -  postInstall = ''
> -    rm -rf $out/obs-plugins $out/data
> -  '';
> +  cmakeFlags = [
> +    (lib.cmakeBool "LINUX_PORTABLE" false)

I did a quick look into the other plugins: `obs-vertical-canvas`, `obs-transition-table`, `obs-media-controls`, `obs-move-transition`, `obs-source-clone` and `obs-aitum-stream-suite` also use the new template, so `LINUX_PORTABLE` is unused there too and can be cleaned up.

`obs-plugin-countdown` doesn't have the flag, but its postInstall also does nothing now.

`obs-freeze-filter` is the opposite case: it's still on the old template, so its postInstall could be replaced with the flag. The others look fine, but it's worth checking on updates whether the flag becomes unused.
