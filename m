From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes grub1 installer tests
Date: Mon, 17 Sep 2018 12:57:33 +0000
Message-ID: <46769.rc218057355@nixpkgs.nixlore.dev>
In-Reply-To: <46769.rc217975655@nixpkgs.nixlore.dev>
References: <46769@nixpkgs.nixlore.dev> <46769.rc217975655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46769#discussion_r218057355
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

We've had issues fetchpatch-ing from `sources.debian.org` before. The content is not guaranteed to be stable, they do sometimes change or remove files even under the same version in the URL.
It's still used in nixpkgs but let's try to avoid it in the future. So the gitlab repo is the best option if you can find the patches there.
