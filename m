From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veracrypt: 1.23-Hotfix-2 -> 1.24-Hotfix1
Date: Fri, 01 Nov 2019 23:51:48 +0000
Message-ID: <72409.rc341785637@nixpkgs.nixlore.dev>
In-Reply-To: <72409.patch.17e7fb2fefd0@nixpkgs.nixlore.dev>
References: <72409@nixpkgs.nixlore.dev> <72409.patch.17e7fb2fefd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72409#discussion_r341785637
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/veracrypt/default.nix b/pkgs/applications/misc/veracrypt/default.nix
> @@ -4,12 +4,12 @@ with stdenv.lib;
>  
>  stdenv.mkDerivation rec {
>    pname = "veracrypt";
> -  version = "1.23";
> -  minorVersion = "-Hotfix-2";
> +  version = "1.24";
> +  hotfix = "-Hotfix1";

This won't let `nix` know there is an update if an Hotfix2 gets released because it will still be version 1.24
So we should define `version = "1.24-Hotfix1";` instead
