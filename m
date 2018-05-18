From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: Enable on macOS
Date: Fri, 18 May 2018 15:11:57 +0000
Message-ID: <40641.rc189301443@nixpkgs.nixlore.dev>
In-Reply-To: <40641.patch.0828bc5b1fc9@nixpkgs.nixlore.dev>
References: <40641@nixpkgs.nixlore.dev> <40641.patch.0828bc5b1fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40641#discussion_r189301443
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
> @@ -16,6 +15,8 @@ stdenv.mkDerivation ((lib.optionalAttrs (! isNull buildScript) {
>  }) // rec {
>    inherit name src configureFlags;
>  
> +  hardeningDisable = [ "fortify" ];

```hardeningDisable = lib.optional stdenv.isDarwin "fortify";```
