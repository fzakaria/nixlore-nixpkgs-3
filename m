From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: 7.1 -> git
Date: Fri, 14 Apr 2017 14:50:36 +0000
Message-ID: <24829.rc111583583@nixpkgs.nixlore.dev>
In-Reply-To: <24829.rc111387962@nixpkgs.nixlore.dev>
References: <24829@nixpkgs.nixlore.dev> <24829.rc111387962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24829#discussion_r111583583
X-GitHub-Login: bjornfor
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

I think a ```git describe```-like version scheme works best for unstable releases of upstream projects that do releases. (I think the point about using date as version was for projects that didn't do releases at all.) Using ```pre``` assumes you know the next version number. Using ```git describe```-like doesn't assume anything.
