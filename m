From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osquery: 2.5.2 -> 3.2.2
Date: Mon, 23 Apr 2018 14:30:00 +0000
Message-ID: <39336.rc183415678@nixpkgs.nixlore.dev>
In-Reply-To: <39336.rc183384213@nixpkgs.nixlore.dev>
References: <39336@nixpkgs.nixlore.dev> <39336.rc183384213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39336#discussion_r183415678
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -1,59 +1,68 @@
> [...]
> +    sha256 = "0qwj4cy6m25sqwb0irqfqinipx50l4imnz1gqxx147vzfwb52jlq";
>    };
>  
> -  patches = [ ./misc.patch ] ++ lib.optional stdenv.isLinux ./platform-nixos.patch;
> +  patches = [
> +    ./misc.patch
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/facebook/osquery/pull/4267.patch";

Do we need that patch here at all? This `tools/get_platform.py` shouldn't even run if `OSQUERY_PLATFORM` is set…
