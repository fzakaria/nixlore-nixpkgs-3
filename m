From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: getEnv if the attribute is unset
Date: Mon, 04 Nov 2019 10:32:11 +0000
Message-ID: <72376.rc341983565@nixpkgs.nixlore.dev>
In-Reply-To: <72376.rc341883853@nixpkgs.nixlore.dev>
References: <72376@nixpkgs.nixlore.dev> <72376.rc341883853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72376#discussion_r341983565
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
> @@ -82,7 +90,10 @@ in
>  assert args ? localSystem -> !(args ? system || args ? platform);
>  
>  import ./. (builtins.removeAttrs args [ "system" "platform" ] // {
> -  inherit config overlays crossSystem crossOverlays;
> +  inherit overlays crossSystem crossOverlays;
> +
> +  config = defaultConfig // config;

thanks for debugging this and sorry about the breakage!
