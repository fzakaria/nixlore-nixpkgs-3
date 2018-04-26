From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.0.7 -> 1.1.0, according changes
Date: Thu, 26 Apr 2018 08:37:48 +0000
Message-ID: <39512.rc184310723@nixpkgs.nixlore.dev>
In-Reply-To: <39512.rc184234703@nixpkgs.nixlore.dev>
References: <39512@nixpkgs.nixlore.dev> <39512.rc184234703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39512#discussion_r184310723
X-GitHub-Login: Anton-Latukha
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

@jtojnar 
Also HandBrake in the next stable (`1.2.0`) would [switch to FFMPEG](https://github.com/HandBrake/HandBrake/pull/1078), ETA is unknown.

So. Do I try to gather some of the patches originated from HandBrake and scattered across NixPkgs in overrides to package of origin in the next PRs?
