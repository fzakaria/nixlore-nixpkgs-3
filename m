From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent-ps, libtorrent-ps: init at 1.1-37c9d4b
Date: Tue, 08 Jun 2021 15:26:49 +0000
Message-ID: <60982.rc647554300@nixpkgs.nixlore.dev>
In-Reply-To: <60982.patch.1f549d4b5655@nixpkgs.nixlore.dev>
References: <60982@nixpkgs.nixlore.dev> <60982.patch.1f549d4b5655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60982#discussion_r647554300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/rtorrent/ps.nix b/pkgs/tools/networking/p2p/rtorrent/ps.nix
> @@ -0,0 +1,53 @@
> [...]
> +    sed -i -e "s:\\(AC_DEFINE(HAVE_CONFIG_H.*\\):\1  AC_DEFINE(RT_HEX_VERSION, "$RT_HEX_VERSION", for CPP if checks):" configure.ac
> +    grep "AC_DEFINE.*API_VERSION" configure.ac >/dev/null || sed -i -e "s:\\(AC_DEFINE(HAVE_CONFIG_H.*\\):\1  AC_DEFINE(API_VERSION, 0, api version):" configure.ac
> +    sed -i -e 's/rTorrent \" VERSION/rTorrent PS-'"${version}"' " VERSION/' src/ui/download_list.cc
> +  '';
> +  
> +  enableParallelBuilding = true;
> +  
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
