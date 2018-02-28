From: "xurei" <xurei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman : 5.5.2 -> 5.5.3
Date: Wed, 28 Feb 2018 15:17:15 +0000
Message-ID: <35201.rc171277880@nixpkgs.nixlore.dev>
In-Reply-To: <35201.rc169230611@nixpkgs.nixlore.dev>
References: <35201@nixpkgs.nixlore.dev> <35201.rc169230611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35201#discussion_r171277880
X-GitHub-Login: xurei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -16,10 +16,15 @@ stdenv.mkDerivation rec {
>  
>    buildPhase = ":";   # nothing to build
>  
> +  icon = fetchurl {
> +    url = "https://www.getpostman.com/img-rebrand/logo.png";

@fpletz could you show me an example of how to do that ?
My problem is that I can't find an example doing that.
What I want is this :
```
  src = fetchurl {
    url = "https://dl.pstmn.io/download/version/${version}/linux64";
    sha1 = "BC0C6117BEC6D1638FD18A0E2A580617669A9297";
    name = "${name}.tar.gz";
  };

  icon = doSomethingAboutTheDownloadedArchive {}; # <--- this is what I can't figure

  desktopItem = makeDesktopItem {
    name = "postman";
    exec = "postman";
    icon = "${icon}";
    comment = "API Development Environment";
    desktopName = "Postman";
    genericName = "Postman";
    categories = "Application;Development;";
  };
```
(the icon path is `/share/postman/resources/app/assets/icon.png`)
