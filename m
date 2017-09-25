From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purePackages.gen: Don't build on Hydra
Date: Mon, 25 Sep 2017 12:09:30 +0000
Message-ID: <29763.rc140757656@nixpkgs.nixlore.dev>
In-Reply-To: <29763.patch.a672c416ef51@nixpkgs.nixlore.dev>
References: <29763@nixpkgs.nixlore.dev> <29763.patch.a672c416ef51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29763#discussion_r140757656
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pure-modules/gen/default.nix b/pkgs/development/pure-modules/gen/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>      description = "Pure interface generator";
>      homepage = http://puredocs.bitbucket.org/pure-gen.html;
>      license = stdenv.lib.licenses.free;
> -    platforms = stdenv.lib.platforms.linux;

I think `hydraPlatforms = [ ]` might be better for this.
