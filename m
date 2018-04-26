From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.0.7 -> 1.1.0, according changes
Date: Thu, 26 Apr 2018 00:15:48 +0000
Message-ID: <39512.rc184241337@nixpkgs.nixlore.dev>
In-Reply-To: <39512.rc184234703@nixpkgs.nixlore.dev>
References: <39512@nixpkgs.nixlore.dev> <39512.rc184234703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39512#discussion_r184241337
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

Or add patch to libav but disable it by default similarly to the fdk_aac codec:

```nix
  patches = stdenv.lib.optionals withRandomHandbreakPatches [
    # taken from: https://github.com/HandBrake/HandBrake/pull/1006
    # upstream bug: xxx
    (fetchurl {
      url = https://github.com/HandBrake/HandBrake/raw/7a49ab6e54a1fe6f33cf1e1ccbf46c8dd59015d1/contrib/ffmpeg/A21-mp4-sdtp.patch;
      sha256 = "xxx";
    })
  ];
```

and use it with `(libav.override { withRandomHandbreakPatches = true; })`
