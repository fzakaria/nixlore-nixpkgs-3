From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: copy config file in 'prePatch' instead of 'preBuild'
Date: Thu, 16 Apr 2020 10:30:50 +0000
Message-ID: <85055.rc409452144@nixpkgs.nixlore.dev>
In-Reply-To: <85055.patch.8e5c3e0251c2@nixpkgs.nixlore.dev>
References: <85055@nixpkgs.nixlore.dev> <85055.patch.8e5c3e0251c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85055#discussion_r409452144
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/st/default.nix b/pkgs/applications/misc/st/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    inherit patches;
>  
>    configFile = optionalString (conf!=null) (writeText "config.def.h" conf);
> -  preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";
> +  prePatch = optionalString (conf!=null) "cp ${configFile} config.def.h";

Not a `st` user but would those patches not likely fail against a user supplied `configFile` since it has been changed?
