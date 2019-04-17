From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Wed, 17 Apr 2019 20:09:46 +0000
Message-ID: <56281.rc276413130@nixpkgs.nixlore.dev>
In-Reply-To: <56281.rc276389418@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev> <56281.rc276389418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#discussion_r276413130
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -295,6 +295,10 @@ stdenv.mkDerivation {
>        hardening_unsupported_flags+=" stackprotector fortify"
>      ''
>  
> +    + optionalString targetPlatform.isx86_32 ''
> +      hardening_unsupported_flags+=" stackprotector"

Maybe... binutils and musl seemed to get stuck. I don't think anyone supports i686 very well any more.
