From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: 7.1 -> git
Date: Fri, 14 Apr 2017 18:17:16 +0000
Message-ID: <24829.rc111613867@nixpkgs.nixlore.dev>
In-Reply-To: <24829.rc111387962@nixpkgs.nixlore.dev>
References: <24829@nixpkgs.nixlore.dev> <24829.rc111387962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24829#discussion_r111613867
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/apitrace/default.nix b/pkgs/applications/graphics/apitrace/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    name = "apitrace-${version}";
> -  version = "7.1";
> +  version = "7.1-git-20170411";

I've checked the history of `apitrace` releases, it looks like only 2-component versions are used. So the options are:
- `7.2-pre-20170414`
- `7.1-363-ge3509be1`  from `git describe`

I like the second one more. If it's OK, I'll use it and also I'll update the manual.
