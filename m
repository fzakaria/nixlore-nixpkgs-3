From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.0.7 -> 1.1.0, according changes
Date: Thu, 26 Apr 2018 00:07:33 +0000
Message-ID: <39512.rc184240244@nixpkgs.nixlore.dev>
In-Reply-To: <39512.rc184234703@nixpkgs.nixlore.dev>
References: <39512@nixpkgs.nixlore.dev> <39512.rc184234703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39512#discussion_r184240244
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libav/default.nix b/pkgs/development/libraries/libav/default.nix
> @@ -41,7 +41,10 @@ let
>        inherit sha1; # upstream directly provides sha1 of releases over https
>      };
>  
> -    patches = []
> +    patches = [
> +      # From Handbrake
> +      ./A21-mp4-sdtp.patch

I could not find anything either. Asked about it on the PR: https://github.com/HandBrake/HandBrake/pull/1006

Without an upstream bug report, it definitely should not be applied to main libav package. Nixpkgs tries to be as close to upstream as possible to simplify maintenance, adding random patches is widely frowned upon.

You could use `(libav.overrideAttrs (super: {patches = (super.patches or []) ++ [(fetchurl {url = https://github.com/HandBrake/HandBrake/raw/7a49ab6e54a1fe6f33cf1e1ccbf46c8dd59015d1/contrib/ffmpeg/A21-mp4-sdtp.patch; sha256 = "xxx"; })];}))`, but personally, I find it more acceptable to be on Handbrake developers’ bad side than have one more libav package with dubious patches to please abhorrent upstream policies.
