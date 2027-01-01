From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_4: drop
Date: Fri, 01 Jan 2027 20:59:48 +0000
Message-ID: <604795.rc5118873413@nixpkgs.nixlore.dev>
In-Reply-To: <604795.rc5118825023@nixpkgs.nixlore.dev>
References: <604795@nixpkgs.nixlore.dev> <604795.rc5118825023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604795#discussion_r5118873413
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/friction-graphics/package.nix b/pkgs/by-name/fr/friction-graphics/package.nix
> @@ -35,6 +36,15 @@ clangStdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # https://github.com/friction2d/friction/pull/837
> +    (fetchpatch2 {

Good point, for this one `fetchpatch` is better suited. Done, thanks!
