From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump libosinfo packages
Date: Wed, 21 Aug 2019 17:24:07 +0000
Message-ID: <67147.rc316305519@nixpkgs.nixlore.dev>
In-Reply-To: <67147.patch.038fbf017830@nixpkgs.nixlore.dev>
References: <67147@nixpkgs.nixlore.dev> <67147.patch.038fbf017830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67147#discussion_r316305519
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libosinfo/default.nix b/pkgs/development/libraries/libosinfo/default.nix
> @@ -1,44 +1,32 @@
> [...]
> -    })
> -    (fetchpatch {
> -      url = "https://gitlab.com/libosinfo/libosinfo/commit/08fb8316b4ac42fe74c1fa5ca0ac593222cdf81a.patch";
> -      name = "CVE-2019-13313-2.patch";
> -      sha256 = "1f6rhkrgy3j8nmidk97wnz6p35zs1dsd63d3np76q7qs7ra74w9z";
> +    (substituteAll {
> +      src = ./osinfo-db-data-dir.patch;
> +      OSINFO_DB_DATA_DIR = "${osinfo-db}/share";

You will need to lowercase the variable both here and in the file since substitute added some checks that prevent uppercase variables from working: https://github.com/NixOS/nixpkgs/issues/28086
