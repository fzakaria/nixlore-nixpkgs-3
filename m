From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,nixpkgs: only build essentials on i686
Date: Sat, 05 Aug 2017 01:45:02 +0000
Message-ID: <27923.rc131511706@nixpkgs.nixlore.dev>
In-Reply-To: <27923.rc131421051@nixpkgs.nixlore.dev>
References: <27923@nixpkgs.nixlore.dev> <27923.rc131421051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27923#discussion_r131511706
X-GitHub-Login: grahamc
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

Given my comment here: https://github.com/NixOS/nixpkgs/pull/27923#discussion_r131421251 I'll expand:

My intention wasn't for any of the blocking packages to change. ie: `tested` remains completely unchanged. The major change is in not fanning out and building the whole package set.

If this isn't what we want that is okay, but to keep this the same, I think the code here does that correctly.
