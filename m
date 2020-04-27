From: "unya" <unya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoneminder: Path Fix
Date: Mon, 27 Apr 2020 08:18:46 +0000
Message-ID: <83261.rc415607854@nixpkgs.nixlore.dev>
In-Reply-To: <83261.rc397569895@nixpkgs.nixlore.dev>
References: <83261@nixpkgs.nixlore.dev> <83261.rc397569895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83261#discussion_r415607854
X-GitHub-Login: unya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zoneminder/default.nix b/pkgs/servers/zoneminder/default.nix
> @@ -115,7 +115,8 @@ in stdenv.mkDerivation rec {
>  
>      for f in misc/*.policy.in \
>               scripts/*.pl* \
> -             scripts/ZoneMinder/lib/ZoneMinder/Memory.pm.in ; do
> +             scripts/ZoneMinder/lib/ZoneMinder/Memory.pm.in \
> +             scripts/ZoneMinder/lib/ZoneMinder/Event.pm; do

Unfortunately this was a simple bit of paid work - it was hacked up locally by overwriting files in nix store, but provided back as a fix because we (me and the client) both care about upstreaming fixes.

I'd honestly prefer @peterhoeg solution of big fat warning coupled with looping over all Perl files in ZM, as the random calls to hardcoded absolute paths are a bit of a problem.
