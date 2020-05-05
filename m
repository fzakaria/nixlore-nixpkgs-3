From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.3.1 -> 1.3.2
Date: Tue, 05 May 2020 10:59:14 +0000
Message-ID: <86857.rc420025094@nixpkgs.nixlore.dev>
In-Reply-To: <86857.patch.17125fd23500@nixpkgs.nixlore.dev>
References: <86857@nixpkgs.nixlore.dev> <86857.patch.17125fd23500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86857#discussion_r420025094
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -49,15 +49,18 @@ assert stdenv.isDarwin -> AudioToolbox != null && Foundation != null
> [...]
> +    #  internal "special" version information
> +    url = ''https://github.com/HandBrake/HandBrake/releases/download/${version}/HandBrake-${version}-source.tar.bz2'';
> +    sha256 = "0w7jxjrccvxp7g15dv0spildg5apmqp4gwbcqmg58va2gylynvzc";
>    };
>  
>    nativeBuildInputs = [
> -    python2 pkgconfig autoconf automake libtool m4
> +    pkgconfig autoconf automake libtool m4 python2

Tested:

```suggestion
    pkgconfig autoconf automake libtool m4 python3
```
