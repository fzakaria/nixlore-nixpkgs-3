From: "siers" <siers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: export generic builder
Date: Sun, 24 Feb 2019 22:38:10 +0000
Message-ID: <55636.rc259644831@nixpkgs.nixlore.dev>
In-Reply-To: <55636.rc257537194@nixpkgs.nixlore.dev>
References: <55636@nixpkgs.nixlore.dev> <55636.rc257537194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55636#discussion_r259644831
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -97,7 +97,7 @@ let
>            (import ./patchsets.nix {
>              inherit patchSet useRailsExpress ops;
>              patchLevel = ver.patchLevel;
> -          })."${ver.majMinTiny}";
> +          })."${ver.majMinTiny}" or [];

Should I not use the patches if `useRailsExpress` is false within the `mkDerivation`?
