From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl: remove flaky test
Date: Thu, 02 Jan 2020 23:05:24 +0000
Message-ID: <76846.rc362662692@nixpkgs.nixlore.dev>
In-Reply-To: <76846.patch.af292657cd09@nixpkgs.nixlore.dev>
References: <76846@nixpkgs.nixlore.dev> <76846.patch.af292657cd09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76846#discussion_r362662692
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/4.0.nix b/pkgs/development/libraries/gegl/4.0.nix
> @@ -58,11 +58,8 @@ stdenv.mkDerivation rec {
>        sha256 = "1psls61wsrdq5pzpvj22mrm46lpzrw3wkx6li7dv6fyb65wz2n4d";
>      })
>  
> -    # Fix test timeout. Downstream debian patch.
> -    (fetchpatch {
> -      url = "https://salsa.debian.org/gnome-team/gegl/raw/9b7520b38d87cd8ad4b39bf0b8c62d011da25169/debian/patches/increase_test_timeout.patch";
> -      sha256 = "1prc1h1aipjd9db0i1j7nzga4zvk3vl8qsjpz1jzv1wwvz02isly";
> -    })

I think this patch is fixing a different, slower test? ie: we might want to keep both
