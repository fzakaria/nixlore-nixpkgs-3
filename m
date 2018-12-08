From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix test evaluation in restrict-eval
Date: Sat, 08 Dec 2018 18:35:26 +0000
Message-ID: <50342.rc240012734@nixpkgs.nixlore.dev>
In-Reply-To: <50342.rc236012311@nixpkgs.nixlore.dev>
References: <50342@nixpkgs.nixlore.dev> <50342.rc236012311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50342#discussion_r240012734
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -1,6 +1,8 @@
>  with import ../lib;
>  
> -{ nixpkgs ? { outPath = cleanSource ./..; revCount = 130979; shortRev = "gfedcba"; }
> +# `revCount` and `shortRev` are placeholders, that should be filled
> +# automatically for releases by passing the `nixpkgs` argument
> +{ nixpkgs ? { outPath = cleanSourceForImport ./..; revCount = 654321; shortRev = "gfedcba"; }

I don't have time to dive deeper, however, I thought:

>  Update versionSuffix in nixos/release.nix, use git log --format=%an|wc -l to get the commit count 

was supposed to include updating this count. (https://nixos.org/nixos/manual/index.html#at-beta-release-time)

Maybe I'm wrong, and I trust you to do the digging, and I don't feel like I need to be part of making the decision if this is true.
