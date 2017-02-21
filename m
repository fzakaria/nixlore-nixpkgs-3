From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hiawatha: Init at 10.5
Date: Tue, 21 Feb 2017 23:51:20 +0000
Message-ID: <23060.rc102350239@nixpkgs.nixlore.dev>
In-Reply-To: <23060.patch.d46d87ea483a@nixpkgs.nixlore.dev>
References: <23060@nixpkgs.nixlore.dev> <23060.patch.d46d87ea483a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23060#discussion_r102350239
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/hiawatha/default.nix b/pkgs/servers/http/hiawatha/default.nix
> @@ -1,42 +1,40 @@
> [...]
> -               ( if enableMonitor then "-DENABLE_MONITOR=on" else "-DENABLE_MONITOR=off" )
> -               ( if enableRproxy then "-DENABLE_RPROXY=on" else "-DENABLE_RPROXY=off" )
> -               ( if enableTomahawk then "-DENABLE_TOMAHAWK=on" else "-DENABLE_TOMAHAWK=off" )
> -               ( if enableXSLT then "-DENABLE_XSLT=on" else "-DENABLE_XSLT=off" )
> -               ( if enableToolkit then "-DENABLE_TOOLKIT=on" else "-DENABLE_TOOLKIT=off" )
> -               
> -             ];
> +  buildPhase =  "cmake";

Is using `buildPhase` required here? I remembered cmake to be automatically detected if added as a `buildInput`.
