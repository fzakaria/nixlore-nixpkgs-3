From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove stdenv.isCross
Date: Thu, 02 Aug 2018 18:53:52 +0000
Message-ID: <44367.rc207336659@nixpkgs.nixlore.dev>
In-Reply-To: <44367.rc207288303@nixpkgs.nixlore.dev>
References: <44367@nixpkgs.nixlore.dev> <44367.rc207288303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44367#discussion_r207336659
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -137,7 +142,9 @@ let
>  
>      inherit doCheck;
>  
> -    meta = apparmor-meta "user-land utilities";
> +    meta = apparmor-meta "user-land utilities" // {
> +      broken = !(withPython && withPerl);

It requires those features to work.
