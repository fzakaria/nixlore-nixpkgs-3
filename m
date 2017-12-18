From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libva, libva-utils and vaapiIntel: split into v1 and v2
Date: Mon, 18 Dec 2017 10:47:15 +0000
Message-ID: <32796.rc157451544@nixpkgs.nixlore.dev>
In-Reply-To: <32796.rc157446623@nixpkgs.nixlore.dev>
References: <32796@nixpkgs.nixlore.dev> <32796.rc157446623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32796#discussion_r157451544
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libva-utils/default.nix b/pkgs/development/libraries/libva-utils/default.nix
> @@ -1,29 +1,36 @@
> [...]
> +      platforms = platforms.unix;
> +    };
>    };
> +
> +in {
> +  # libva-utils 1.8.3 requires libva 2.0.0+
> +  libva-utils_1 = generic "0pxd9v783p9zh8a9zyi6kaknsbjd4s6lxcyaqqlrbkn1n4yq96ai" libva_2;
> +  libva-utils_2 = generic "02n51cvp8bzzjk4fargwvgh7z71y8spg24hqgaawbp3p3ahh7xxi" libva_2;

Actually, the passed hash parameter isn't even used :-)
