From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgithg: 17.1.4 -> 18.1.4
Date: Fri, 17 Aug 2018 13:15:45 +0000
Message-ID: <45250.rc210905126@nixpkgs.nixlore.dev>
In-Reply-To: <45250.patch.e5f381375155@nixpkgs.nixlore.dev>
References: <45250@nixpkgs.nixlore.dev> <45250.patch.e5f381375155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45250#discussion_r210905126
X-GitHub-Login: Mic92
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

Would removing the whole jre work or just symlinking our jre inplace to that path?
