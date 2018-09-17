From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes grub1 installer tests
Date: Mon, 17 Sep 2018 07:58:23 +0000
Message-ID: <46769.rc217975655@nixpkgs.nixlore.dev>
In-Reply-To: <46769.patch.932c8f4c13d0@nixpkgs.nixlore.dev>
References: <46769@nixpkgs.nixlore.dev> <46769.patch.932c8f4c13d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46769#discussion_r217975655
X-GitHub-Login: xeji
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

`sources.debian.org` is not version controlled, they tend to remove/change files  so we get 404s and broken hashes later.

Can you please try to find the patches in their gitlab repo: https://salsa.debian.org/grub-team/grub/tree/master/debian/patches  - they should all be there somewhere, although maybe not all int the `grub-team` project.
