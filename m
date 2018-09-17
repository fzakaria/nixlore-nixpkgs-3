From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes grub1 installer tests
Date: Mon, 17 Sep 2018 12:36:53 +0000
Message-ID: <46769.rc218050943@nixpkgs.nixlore.dev>
In-Reply-To: <46769.rc217975655@nixpkgs.nixlore.dev>
References: <46769@nixpkgs.nixlore.dev> <46769.rc217975655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46769#discussion_r218050943
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -1,52 +1,61 @@
> -{stdenv, fetchurl, autoreconfHook, texinfo, buggyBiosCDSupport ? true}:
> +{stdenv, fetchurl, fetchpatch, autoreconfHook, texinfo, buggyBiosCDSupport ? true}:
>  
> +let
> +  baseUrl = "https://sources.debian.org/data/main/g/grub/0.97-73/debian/patches";

You can change `baseUrl` to -> https://salsa.debian.org/grub-team/grub-legacy/raw/debian/0.97-73/debian/patches

The **corrected** hashes are the same.
I also checked and all the files referenced here are there also.
