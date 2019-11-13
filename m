From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: 13.2.1 -> 13.5.0
Date: Wed, 13 Nov 2019 10:35:40 +0000
Message-ID: <73255.rc345683140@nixpkgs.nixlore.dev>
In-Reply-To: <73255.patch.72889fd7983c@nixpkgs.nixlore.dev>
References: <73255@nixpkgs.nixlore.dev> <73255.patch.72889fd7983c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73255#discussion_r345683140
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19798,9 +19798,7 @@ in
>  
>    mediainfo-gui = callPackage ../applications/misc/mediainfo-gui { };
>  
> -  # mediathekview needs JavaFX, which currently only is available inside OracleJRE
> -  # we might be able to get rid of it, as soon as we have an OpenJRE with OpenJFX included
> -  mediathekview = callPackage ../applications/video/mediathekview { jre = oraclejre; };
> +  mediathekview = callPackage ../applications/video/mediathekview { jre = openjdk11; };

Previously it pulled only a simple JRE, now it's pulling a full JDK. I suppose this is the main reason for the big closure size increase.
I don't know if there is a way to use only the JRE from `openjdk11`. Or maybe it could pull `adoptopenjdk-jre-bin` instead?
