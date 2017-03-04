From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.3 -> 0.9.4
Date: Sat, 04 Mar 2017 13:39:47 +0000
Message-ID: <23338.rc104288105@nixpkgs.nixlore.dev>
In-Reply-To: <23338.patch.c4d2d2973ea1@nixpkgs.nixlore.dev>
References: <23338@nixpkgs.nixlore.dev> <23338.patch.c4d2d2973ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23338#discussion_r104288105
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buildbot/default.nix b/pkgs/development/tools/build-managers/buildbot/default.nix
> @@ -70,7 +71,7 @@ pythonPackages.buildPythonApplication (rec {
>      homepage = http://buildbot.net/;
>      description = "Continuous integration system that automates the build/test cycle";
>      maintainers = with maintainers; [ nand0p ryansydnor ];
> -    platforms = platforms.linux;
> +    platforms = platforms.all;

don't set it to all, `buildPythonPackage` will set the right value.
