From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,nixpkgs: only build essentials on i686
Date: Fri, 04 Aug 2017 15:43:40 +0000
Message-ID: <27923.rc131421051@nixpkgs.nixlore.dev>
In-Reply-To: <27923.patch.641e071be9ef@nixpkgs.nixlore.dev>
References: <27923@nixpkgs.nixlore.dev> <27923.patch.641e071be9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27923#discussion_r131421051
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -106,8 +116,8 @@ in rec {
>          (all nixos.tests.xfce)
>  
>          nixpkgs.tarball
> -        (all nixpkgs.emacs)
> -        (all nixpkgs.jdk)
> +        (all allSupportedNixpkgs.emacs)
> +        (all allSupportedNixpkgs.jdk)

This looks like the wrong place to build these packages. Shouldn't we rather move this to nixpkgs instead of having it in NixOS?
