From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Mon, 29 May 2017 11:59:36 +0000
Message-ID: <25980.rc118922206@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.07f781bd8d8b@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.07f781bd8d8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r118922206
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -87,6 +87,7 @@ stdenv.mkDerivation (attrs // {
>      ++ lib.optional stdenv.isDarwin darwin.libobjc
>      ++ buildInputs;
>  
> +  #name = builtins.trace (attrs.name or "no attr.name" ) "${namePrefix}${gemName}-${version}";

debug
