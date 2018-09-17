From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes grub1 installer tests
Date: Mon, 17 Sep 2018 12:37:57 +0000
Message-ID: <46769.rc218051239@nixpkgs.nixlore.dev>
In-Reply-To: <46769.rc217975655@nixpkgs.nixlore.dev>
References: <46769@nixpkgs.nixlore.dev> <46769.rc217975655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46769#discussion_r218051239
X-GitHub-Login: samueldr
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

Hm! Though I hadn't verified elsewhere whether it was a safe location, I verified that other locations in Nixpkgs used `sources.debian.org`. You say "not version controlled", but I see the version in the URL, which I would assume [always match with a released version](https://sources.debian.org/data/main/g/grub/) (since I see those). Is it that even though they are versioned, they may change?
