From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] habitat: 0.8.0 -> 0.30.2
Date: Tue, 21 Feb 2017 03:47:10 +0000
Message-ID: <22984.rc102127896@nixpkgs.nixlore.dev>
In-Reply-To: <22984.rc102124789@nixpkgs.nixlore.dev>
References: <22984@nixpkgs.nixlore.dev> <22984.rc102124789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22984#discussion_r102127896
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
> @@ -1,26 +1,26 @@
> [...]
> -  sourceRoot = "habitat-${version}-src/components/hab";
> +  depsSha256 = "0sfnsxx2pbz59vg8x40s214v6cfg3wlff098fbdqii1i33qxkpaa";
>  
> -  depsSha256 = "1612jaw3zdrgrb56r755bb18l8szdmf1wi7p9lpv3d2gklqcb7l1";
> +  buildInputs = [ /* libsodium libarchive openssl */ ];
>  
> -  buildInputs = [ libsodium libarchive openssl ];
> +  nativeBuildInputs = [ /* pkgconfig */ ];

It's still a work in progress. It's blocked by https://github.com/habitat-sh/habitat/issues/1798 currently. In my testing so far, `habitat` works fine with no chroot. Once I have completed packaging the latest version, I will test and close https://github.com/habitat-sh/habitat/issues/994 before merging this pull request.
