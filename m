From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgithg: 18.2.4 -> 18.2.9
Date: Sat, 03 Aug 2019 15:25:03 +0000
Message-ID: <65473.rc310354847@nixpkgs.nixlore.dev>
In-Reply-To: <65473.patch.c089c155df98@nixpkgs.nixlore.dev>
References: <65473@nixpkgs.nixlore.dev> <65473.patch.c089c155df98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65473#discussion_r310354847
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
> @@ -1,64 +1,82 @@
> [...]
> -    # prevent using packaged jre
> -    rm -r ${pkg_path}/jre
> -    mkdir -pv ${bin_path}
> -    jre=${jre.home}
> -    makeWrapper ${pkg_path}/bin/smartgit.sh ${bin_path}/smartgit \
> -      --prefix PATH : ${runtime_paths} \
> -      --prefix LD_LIBRARY_PATH : ${runtime_lib_paths} \
> +  preConfigure = with stdenv.lib; ''

This should be in `preFixup`.
