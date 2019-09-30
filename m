From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmapshack: 1.13.1 -> 1.13.2
Date: Mon, 30 Sep 2019 21:10:45 +0000
Message-ID: <68609.rc329788172@nixpkgs.nixlore.dev>
In-Reply-To: <68609.rc329560497@nixpkgs.nixlore.dev>
References: <68609@nixpkgs.nixlore.dev> <68609.rc329560497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68609#discussion_r329788172
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qmapshack/default.nix b/pkgs/applications/misc/qmapshack/default.nix
> @@ -1,12 +1,15 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://bitbucket.org/maproom/qmapshack/downloads/${pname}-${version}.tar.gz";
> -    sha256 = "15x1b2q0hr1vx006f9hjc4cvfjvxvfdwybw32qvczdyc3crq0mc9";
> +  src = fetchFromGitHub {
> +    owner = "Maproom";
> +    repo = pname;
> +    rev = "763cfc149566325cce9e4690cb7b5f986048f86a";

Well, there are 3 commits:
```nix
    (fetchpatch { # [QMS-3] Add QMapTool from former sub-repo
      url = "https://github.com/Maproom/qmapshack/commit/c6e5240ec25b91d3320f265346a904b5bd906363.patch";
      sha256 = "1fi3jzik4h3q9irrw4lg65am15rfskv2969avazp54wjcrsfbk1r";
    })
    (fetchpatch { # [QMS-3] Add qmt_map2jnx from former sub-repo
      url = "https://github.com/Maproom/qmapshack/commit/79a266943a40bee8fa5e71776c6a76c4d46bfbf8.patch";
      sha256 = "0mgdcjnzb3bw11ybhzfr5w3afrfcl1wvrj48yzapd220dihpsf7d";
    })
    (fetchpatch { # [QMS-3] Add qmt_rgb2pct from former sub-repo
      url = "https://github.com/Maproom/qmapshack/commit/763cfc149566325cce9e4690cb7b5f986048f86a.patch";
      sha256 = "14xiazsysywnp76253alkgmsk1xcxm6bjhxsgf0if6fvg0l1f7cb";
    })
```
But the problem is that the first commit contains .png images, but those images are missed from the .patch above. It looks like GitHub strips binary files from patch. I can use `fetchurl` for those .png images, but how to put them into qmapshack source tree?
