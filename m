From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep: enable all platforms
Date: Fri, 16 Feb 2018 20:53:13 +0000
Message-ID: <35054.rc168867458@nixpkgs.nixlore.dev>
In-Reply-To: <35054.patch.70a85de23be1@nixpkgs.nixlore.dev>
References: <35054@nixpkgs.nixlore.dev> <35054.patch.70a85de23be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35054#discussion_r168867458
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dep/default.nix b/pkgs/development/tools/dep/default.nix
> @@ -21,7 +21,6 @@ buildGoPackage rec {
>      homepage = https://github.com/golang/dep;
>      description = "Go dependency management tool";
>      license = licenses.bsd3;
> -    platforms = platforms.linux;

Can you use `platforms.all` instead? That way we don't rely on the default value being sensible.
