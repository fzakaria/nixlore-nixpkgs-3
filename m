From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: disable bindnow hardening
Date: Thu, 22 Mar 2018 18:09:53 +0000
Message-ID: <37641.rc176520955@nixpkgs.nixlore.dev>
In-Reply-To: <37641.patch.bd6c163d95e8@nixpkgs.nixlore.dev>
References: <37641@nixpkgs.nixlore.dev> <37641.patch.bd6c163d95e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37641#discussion_r176520955
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
> @@ -103,6 +103,8 @@ stdenv.mkDerivation ((lib.optionalAttrs (! isNull buildScript) {
>    
>    enableParallelBuilding = true;
>  
> +  hardeningDisable = [ "bindnow" ];

Can you add a comment here, linking to the Nixpkgs & WineHQ bugs.
