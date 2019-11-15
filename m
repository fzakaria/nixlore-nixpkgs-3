From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: 13.2.1 -> 13.5.0
Date: Fri, 15 Nov 2019 09:13:29 +0000
Message-ID: <73255.rc346724167@nixpkgs.nixlore.dev>
In-Reply-To: <73255.rc345683140@nixpkgs.nixlore.dev>
References: <73255@nixpkgs.nixlore.dev> <73255.rc345683140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73255#discussion_r346724167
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

Hum yeah it needs JavaFX, apparently it's [not part of AdoptOpenJDK build yet](https://adoptopenjdk.net/migration.html#openjfx) ... :/

So yes only our OpenJDK ships with OpenJFX since #63574
And we don't have a simple JRE with OpenJFX.
