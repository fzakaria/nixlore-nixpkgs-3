From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OldSindhi / MarathiCursive Fonts update
Date: Sat, 16 May 2020 08:53:21 +0000
Message-ID: <87925.rc426134547@nixpkgs.nixlore.dev>
In-Reply-To: <87925.patch.26cbda79292f@nixpkgs.nixlore.dev>
References: <87925@nixpkgs.nixlore.dev> <87925.patch.26cbda79292f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87925#discussion_r426134547
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/oldsindhi/default.nix b/pkgs/data/fonts/oldsindhi/default.nix
> @@ -1,26 +1,25 @@
> [...]
>  let
> -  version = "0.1";
> +  version = "1.0";
>  in fetchzip rec {
>    name = "oldsindhi-${version}";
>  
> -  url = "https://github.com/MihailJP/oldsindhi/releases/download/0.1/OldSindhi-0.1.7z";
> +  url = "https://github.com/MihailJP/oldsindhi/releases/download/v1.0/OldSindhi-1.0.tar.xz";

```suggestion
  url = "https://github.com/MihailJP/oldsindhi/releases/download/v${version}/OldSindhi-${version}.tar.xz";
```
