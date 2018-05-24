From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Thu, 24 May 2018 07:31:16 +0000
Message-ID: <41009.rc190489125@nixpkgs.nixlore.dev>
In-Reply-To: <41009.patch.02297beade78@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev> <41009.patch.02297beade78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#discussion_r190489125
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/mist.nix b/pkgs/applications/altcoins/mist.nix
> @@ -56,7 +56,7 @@ let
>    };
>  in
>  buildFHSUserEnv {
> -  name = "mist";
> +  inherit name;

This seems to clash with another derivation named above: https://github.com/matthewbauer/nixpkgs/blob/931b6c016ea89978381df514511b8b663433d345/pkgs/applications/altcoins/mist.nix#L28
