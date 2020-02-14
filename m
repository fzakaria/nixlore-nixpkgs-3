From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update and add some Octoprint plugins
Date: Fri, 14 Feb 2020 17:09:51 +0000
Message-ID: <80057.rc379546007@nixpkgs.nixlore.dev>
In-Reply-To: <80057.patch.61a637aa6467@nixpkgs.nixlore.dev>
References: <80057@nixpkgs.nixlore.dev> <80057.patch.61a637aa6467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80057#discussion_r379546007
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -168,13 +168,13 @@ let
>  
>      printtimegenius = buildPlugin rec {
>        pname = "PrintTimeGenius";
> -      version = "2.0.2";
> +      version = "2.2.1";

In case you didn't notice: typically you also need to update the `marlin-calc` package to the version listed here: https://github.com/eyal0/OctoPrint-PrintTimeGenius/tree/master/octoprint_PrintTimeGenius/analyzers

This time there have been no changes to `marlin-calc` (except for adding a windows cross build target, which doesn't concern us at all), so you're fine.
