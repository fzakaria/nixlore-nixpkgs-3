From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktorrent: 5.1.0 -> 5.1.2
Date: Wed, 04 Sep 2019 07:15:30 +0000
Message-ID: <68086.rc320605059@nixpkgs.nixlore.dev>
In-Reply-To: <68086.rc320594886@nixpkgs.nixlore.dev>
References: <68086@nixpkgs.nixlore.dev> <68086.rc320594886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68086#discussion_r320605059
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libktorrent/default.nix b/pkgs/development/libraries/libktorrent/default.nix
> @@ -4,14 +4,14 @@
>  }:
>  
>  let
> -    mainVersion = "5.1";
> +  mainVersion = "5.1.2";

I think `mainVersion` specifies ktorrent version while `version` specifies libktorrent version
In some cases `mainVersion` has format x.y while full ktorrent version has patch version, in other cases `mainVersion` has patch version as well and matches with ktorrent version. 

I'm not sure what should be done here. You could see different directory structure here used by ktorrent here https://download.kde.org/stable/ktorrent/
