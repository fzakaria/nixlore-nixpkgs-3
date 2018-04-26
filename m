From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.0.7 -> 1.1.0, according changes
Date: Thu, 26 Apr 2018 00:19:46 +0000
Message-ID: <39512.rc184241792@nixpkgs.nixlore.dev>
In-Reply-To: <39512.rc184234703@nixpkgs.nixlore.dev>
References: <39512@nixpkgs.nixlore.dev> <39512.rc184234703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39512#discussion_r184241792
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
Ok. I would parse that line tomorrow.
I thought to use `fetchpatch`. But since filename is the same - `fetchurl`.

Also I can gather HandBrake patches into this package overrides.
For example: https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=handbrake+patch&type=
And also find patches from HandBrake upstream itself.

I saw how other HandBrake patches was done in NixPkgs and did the same way.

I am learning.

Thank you.
