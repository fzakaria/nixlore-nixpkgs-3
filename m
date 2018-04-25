From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.0.7 -> 1.1.0, according changes
Date: Wed, 25 Apr 2018 23:47:48 +0000
Message-ID: <39512.rc184237598@nixpkgs.nixlore.dev>
In-Reply-To: <39512.rc184234703@nixpkgs.nixlore.dev>
References: <39512@nixpkgs.nixlore.dev> <39512.rc184234703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39512#discussion_r184237598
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
I searched and could not find a LibAV upstream issue about this patch.
I can ask HandBrake upstream about this if needed.

Is it better to use URL and hash of `master` branch of upstream, or a URL or that commit tree?
In first case it would fail with hash error on any patch change. But error would be clear.
On second case - it would work until it is going to not.
