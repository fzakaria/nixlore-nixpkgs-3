From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Fri, 08 Mar 2019 10:20:07 +0000
Message-ID: <56227.rc263729505@nixpkgs.nixlore.dev>
In-Reply-To: <56227.patch.5a455a58aae1@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.patch.5a455a58aae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r263729505
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -23,7 +23,7 @@
>    localSystem
>  
>  , # The system packages will ultimately be run on.
> -  crossSystem ? localSystem
> +  crossSystem

I can imagine someone, who doesn't use `<nixpkgs/default.nix>`, but uses `<nixpkgs/pkgs/top-level/default.nix>` to remove all the impurities, introduced in `impure.nix`. Previously everything except `localSystem` had defaults.
