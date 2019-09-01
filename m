From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: Fix gobject-introspection
Date: Sun, 01 Sep 2019 22:27:24 +0000
Message-ID: <67884.rc319777489@nixpkgs.nixlore.dev>
In-Reply-To: <67884.rc319774284@nixpkgs.nixlore.dev>
References: <67884@nixpkgs.nixlore.dev> <67884.rc319774284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67884#discussion_r319777489
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -91,6 +91,7 @@ in python3.pkgs.buildPythonApplication rec {
>      wrapGAppsHook
>      xorg.libXtst
>      xorg.libxkbfile
> +    gobject-introspection # Temporary fix, see https://github.com/NixOS/nixpkgs/issues/56943

@worldofpeace is it better to remove `strictDeps` vs listing twice? If so, why?
