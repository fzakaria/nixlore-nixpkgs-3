From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: add supports, xkdb, and many fixes
Date: Sun, 26 Aug 2018 18:45:02 +0000
Message-ID: <45657.rc212835286@nixpkgs.nixlore.dev>
In-Reply-To: <45657.patch.866f9bb578d4@nixpkgs.nixlore.dev>
References: <45657@nixpkgs.nixlore.dev> <45657.patch.866f9bb578d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45657#discussion_r212835286
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navit/default.nix b/pkgs/applications/misc/navit/default.nix
> @@ -1,17 +1,27 @@
> [...]
>    name = "navit-${version}";
>    version = "0.5.1";
>  
>    src = fetchFromGitHub {
>      owner = "navit-gps";
>      repo = "navit";
> -    rev = "v${version}";
> +    rev = version;

Why did you change this? Looks like they do tag their releases with `v${version}`: https://github.com/navit-gps/navit/releases
