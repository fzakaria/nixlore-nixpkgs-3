From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs: refactor needless quoting of homepage meta attribute
Date: Mon, 31 Jul 2017 20:10:03 +0000
Message-ID: <27809.rc130448530@nixpkgs.nixlore.dev>
In-Reply-To: <27809.patch.96df1670b290@nixpkgs.nixlore.dev>
References: <27809@nixpkgs.nixlore.dev> <27809.patch.96df1670b290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27809#discussion_r130448530
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vulnix/requirements.nix b/pkgs/tools/security/vulnix/requirements.nix
> @@ -22,7 +22,6 @@ rec {
>      ]);
>  
>      meta = with stdenv.lib; {
> -      homepage = ;

This package wasn't declaring any homepage anyways, so I removed the attribute.
