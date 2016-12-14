From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrectsel: init at 0.3.2
Date: Wed, 14 Dec 2016 23:58:31 +0000
Message-ID: <21153.rc92518288@nixpkgs.nixlore.dev>
In-Reply-To: <21153.patch.e4aa551e12b2@nixpkgs.nixlore.dev>
References: <21153@nixpkgs.nixlore.dev> <21153.patch.e4aa551e12b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21153#discussion_r92518288
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/ffcast/default.nix b/pkgs/tools/X11/ffcast/default.nix
> @@ -1,13 +1,12 @@
> [...]
>    name = "ffcast-${version}";
>    version = "2.5.0";
> -  rev = "7c3bf681e7ca9b242e55dbf0c07856ed994d94e9";
>  
> -  src = fetchgit {
> -    url = https://github.com/lolilolicon/FFcast;
> -    sha256 = "1s1y6rqjq126jvdzc75wz20szisbz8h8fkphlwxcxzl9xll17akj";
> +  src = fetchurl {

we usually use fetchFromGitHub here, because zip archives are more stable.
