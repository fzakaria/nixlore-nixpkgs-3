From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emem: 0.2.41 -> 0.2.42
Date: Sat, 18 Mar 2017 02:12:29 +0000
Message-ID: <23976.rc106770395@nixpkgs.nixlore.dev>
In-Reply-To: <23976.rc106694726@nixpkgs.nixlore.dev>
References: <23976@nixpkgs.nixlore.dev> <23976.rc106694726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23976#discussion_r106770395
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/emem/default.nix b/pkgs/applications/misc/emem/default.nix
> @@ -2,14 +2,14 @@
> [...]
>    pname = "emem";
> -  version = "0.2.41";
> +  version = "0.2.42";
>    name = "${pname}-${version}";
>  
>    inherit jdk;
>  
>    src = fetchurl {

yup, easily. you look at the release url, such as https://github.com/ebzzry/emem/archive/v0.2.42.tar.gz at the end it is v0.2.42 ; so your rev would be:
rev = "v${version}";
if it didnt have v before version, rev would be rev = version or rev = "${version}"; whichever
