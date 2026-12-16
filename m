From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins: remove redundant `LINUX_PORTABLE` flag
Date: Wed, 16 Dec 2026 10:53:21 +0000
Message-ID: <603087.rc4944636808@nixpkgs.nixlore.dev>
In-Reply-To: <603087.rc4943175431@nixpkgs.nixlore.dev>
References: <603087@nixpkgs.nixlore.dev> <603087.rc4943175431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603087#discussion_r4944636808
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

thanks for catching that, should be all fixed, and freeze filter did indeed work with the flag :)
