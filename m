From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgithg: 17.1.4 -> 18.1.4
Date: Fri, 17 Aug 2018 13:46:01 +0000
Message-ID: <45250.rc210913786@nixpkgs.nixlore.dev>
In-Reply-To: <45250.rc210905126@nixpkgs.nixlore.dev>
References: <45250@nixpkgs.nixlore.dev> <45250.rc210905126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45250#discussion_r210913786
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
> @@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
>      mkdir -pv ${pkg_path}
>      # unpacking should have produced a dir named 'smartgit'
>      cp -a smartgit/* ${pkg_path}
> +    # prevent using packaged jre
> +    mv ${pkg_path}/jre/bin/java ${pkg_path}/jre/bin/java-unused

Yes, the whole `jre/` directory can be removed. I will update it.
