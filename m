From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] x11idle: update version, repository
Date: Wed, 04 Jul 2018 17:40:18 +0000
Message-ID: <35676.rc200180679@nixpkgs.nixlore.dev>
In-Reply-To: <35676.patch.f8b0e53f768a@nixpkgs.nixlore.dev>
References: <35676@nixpkgs.nixlore.dev> <35676.patch.f8b0e53f768a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35676#discussion_r200180679
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/x11idle/default.nix b/pkgs/tools/misc/x11idle/default.nix
> @@ -1,12 +1,14 @@
> [...]
> -  name = "x11idle-unstable-2018-06-16";
> +stdenv.mkDerivation rec {
> +
> +  version = "9.1.9";
> +  name = "x11idle-org-${version}";
>  
>    src = fetchgit {
>      url = "https://code.orgmode.org/bzg/org-mode.git";

Would it be possible to jut use https://code.orgmode.org/bzg/org-mode/raw/release_9.1.13/contrib/scripts/x11idle.c as the source? That would be much smaller.
