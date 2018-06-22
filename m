From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] some overrideDerivation cleanups
Date: Fri, 22 Jun 2018 19:34:47 +0000
Message-ID: <41732.rc197548396@nixpkgs.nixlore.dev>
In-Reply-To: <41732.patch.02f11bca6095@nixpkgs.nixlore.dev>
References: <41732@nixpkgs.nixlore.dev> <41732.patch.02f11bca6095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41732#discussion_r197548396
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/gaps.nix b/pkgs/applications/window-managers/i3/gaps.nix
> @@ -11,15 +11,14 @@ i3.overrideDerivation (super : rec {
> [...]
>        echo -n "${version} (${releaseDate})" > ./i3-${version}/I3_VERSION
>    '';
>  
>    # fatal error: GENERATED_config_enums.h: No such file or directory
>    enableParallelBuilding = false;
> -}) // {
>  
>    meta = with stdenv.lib; {

I don't think meta works with overrideAttrs. Can you confirm that the meta is still being applied? I thought you still had to do a union like with overrideDerivation.
