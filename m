From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.14.2.1 -> 4.15.1
Date: Thu, 07 Nov 2019 14:24:35 +0000
Message-ID: <72956.rc343676780@nixpkgs.nixlore.dev>
In-Reply-To: <72956.rc343674830@nixpkgs.nixlore.dev>
References: <72956@nixpkgs.nixlore.dev> <72956.rc343674830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72956#discussion_r343676780
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -1,15 +1,15 @@
> [...]
>    pname = "rpm";
> -  version = "4.14.2.1";
> +  version = "4.15.0";
>  
>    src = fetchurl {
> -    url = "http://ftp.rpm.org/releases/rpm-4.14.x/rpm-${version}.tar.bz2";
> -    sha256 = "1nmck2fq9h85fgs3zhh6w1avlw5y16cbz5khd459ry3jfd5w4f8i";
> +    url = "http://ftp.rpm.org/releases/rpm-${lib.versions.majorMinor version}.x/rpm-${version}.tar.bz2";

Good idea!
