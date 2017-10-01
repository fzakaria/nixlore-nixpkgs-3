From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 20170613 -> 2017-09-29T19-16-56Z
Date: Sun, 01 Oct 2017 22:27:24 +0000
Message-ID: <29994.rc142042463@nixpkgs.nixlore.dev>
In-Reply-To: <29994.patch.1983e6c8ccdd@nixpkgs.nixlore.dev>
References: <29994@nixpkgs.nixlore.dev> <29994.patch.1983e6c8ccdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29994#discussion_r142042463
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
> @@ -3,12 +3,12 @@
> [...]
>  
> -  shortVersion = "20170613";
> -  longVersion = "2017-06-13T19-01-01Z";
> +  shortVersion = "20170805";
> +  longVersion = "2017-08-05T00-00-53Z";
>  
>    src = fetchurl {
>      url = "https://github.com/minio/minio/archive/RELEASE.${lib.replaceStrings [":"] ["-"] longVersion}.tar.gz";

`replaceStrings` is not needed, just use `${version}`.
