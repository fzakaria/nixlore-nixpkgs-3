From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] Statically built Nix
Date: Wed, 17 Apr 2019 20:23:04 +0000
Message-ID: <56281.rc276418075@nixpkgs.nixlore.dev>
In-Reply-To: <56281.rc276389418@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev> <56281.rc276389418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281#discussion_r276418075
X-GitHub-Login: Ericson2314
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

that combination or in isolation? `with targetPlatform.isx86_32 && targetPlatform.isMusl` I'd be more comfortable with that.
