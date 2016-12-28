From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] physlock: git-20150126 -> 0.5
Date: Wed, 28 Dec 2016 10:55:50 +0000
Message-ID: <20951.rc94019459@nixpkgs.nixlore.dev>
In-Reply-To: <20951.rc91489774@nixpkgs.nixlore.dev>
References: <20951@nixpkgs.nixlore.dev> <20951.rc91489774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20951#discussion_r94019459
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/physlock/default.nix b/pkgs/misc/screensavers/physlock/default.nix
> @@ -1,13 +1,11 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> -  version = "git-20150126";
> -  name = "physlock-${version}";
> -  src = fetchFromGitHub {
> -    owner  = "muennich";
> -    repo   = "physlock";
> -    rev    = "b64dccc8c22710f8bf01eb5419590cdb0e65cabb";

I am afraid that _without_ fetchFromGitHub the hash of the tarball is unstable over time.
