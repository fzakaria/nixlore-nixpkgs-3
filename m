From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: fix package
Date: Fri, 08 May 2020 14:17:59 +0000
Message-ID: <87254.rc422169417@nixpkgs.nixlore.dev>
In-Reply-To: <87254.rc422152841@nixpkgs.nixlore.dev>
References: <87254@nixpkgs.nixlore.dev> <87254.rc422152841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87254#discussion_r422169417
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20158,7 +20158,7 @@ in
>  
>    joe = callPackage ../applications/editors/joe { };
>  
> -  josm = callPackage ../applications/misc/josm { };
> +  josm = callPackage ../applications/misc/josm { jre = jdk11; };

Since we have no `jre11` alias or `jdk11.jre`, only `jre = jre8`. Version 11 is preferable for JOSM.
