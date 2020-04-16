From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoneminder: Path Fix
Date: Thu, 16 Apr 2020 14:53:05 +0000
Message-ID: <83261.rc409621296@nixpkgs.nixlore.dev>
In-Reply-To: <83261.rc397569895@nixpkgs.nixlore.dev>
References: <83261@nixpkgs.nixlore.dev> <83261.rc397569895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83261#discussion_r409621296
X-GitHub-Login: veprbl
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

With this PR you propose to do two substitutions in scripts/ZoneMinder/lib/ZoneMinder/Event.pm and neither of them was needed at the time. If we were to merge this right now, this would be removed by the next attentive person unless you provide a reference for why this is needed (e.g. "we expect it to break in the future because ...").
