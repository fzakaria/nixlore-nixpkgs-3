From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] update some elementary thirdparty apps
Date: Sat, 10 Nov 2018 13:22:40 +0000
Message-ID: <49560.rc232452003@nixpkgs.nixlore.dev>
In-Reply-To: <49560.patch.0a2420bccd56@nixpkgs.nixlore.dev>
References: <49560@nixpkgs.nixlore.dev> <49560.patch.0a2420bccd56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49560#discussion_r232452003
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/nasc/default.nix b/pkgs/applications/science/math/nasc/default.nix
> @@ -7,49 +7,39 @@
> [...]
>      rev = version;
> -    sha256 = "0p74953pdgsijvqj3msssqiwm6sc1hzp68dlmjamqrqirwgqv5aa";
> +    sha256 = "1rrp3djsv7lrgsqjn7x50msv0c5ffhz90lj1v11di0kp05m6q9j9";
>    };
>  
> -  patches = [
> -    # Install libqalculatenasc.so
> -    (fetchpatch {

@worldofpeace Is there a reason you removed this patch?  I tried out `nasc` after the `libqalculate` update today and it failed to start because it couldn't find the `libqalculatenasc.so` library.  For now, I've fixed this by linking `libqalculatenasc` as a static library: 698ad2dd4db9a8e8d32e9d875d52916f81e62d08
