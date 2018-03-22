From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: disable bindnow hardening
Date: Thu, 22 Mar 2018 18:15:10 +0000
Message-ID: <37641.rc176522819@nixpkgs.nixlore.dev>
In-Reply-To: <37641.rc176520955@nixpkgs.nixlore.dev>
References: <37641@nixpkgs.nixlore.dev> <37641.rc176520955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37641#discussion_r176522819
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
> @@ -103,6 +103,8 @@ stdenv.mkDerivation ((lib.optionalAttrs (! isNull buildScript) {
>    
>    enableParallelBuilding = true;
>  
> +  hardeningDisable = [ "bindnow" ];

Done.
