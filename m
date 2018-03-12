From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rush: fix build
Date: Mon, 12 Mar 2018 23:31:52 +0000
Message-ID: <36822.rc173978498@nixpkgs.nixlore.dev>
In-Reply-To: <36822.patch.50d3c09e6750@nixpkgs.nixlore.dev>
References: <36822@nixpkgs.nixlore.dev> <36822.patch.50d3c09e6750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36822#discussion_r173978498
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/rush/default.nix b/pkgs/shells/rush/default.nix
> @@ -8,7 +8,12 @@ stdenv.mkDerivation rec {
>      sha256 = "1vxdb81ify4xcyygh86250pi50krb16dkj42i5ii4ns3araiwckz";
>    };
>  
> -  patches = [ ./fix-format-security-error.patch ];
> +  patches = [ ./fix-format-security-error.patch
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/r/rush/1.8+dfsg-1.1/debian/patches/intprops.patch";

Unfortunately this is not a stable URL. When Debian releases new versions this version will go away. As the packaging it not in version control either, we should copy the patch into nixpkgs.
