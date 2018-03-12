From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Prepare for #34444
Date: Mon, 12 Mar 2018 23:20:58 +0000
Message-ID: <36885.rc173976695@nixpkgs.nixlore.dev>
In-Reply-To: <36885.rc173975804@nixpkgs.nixlore.dev>
References: <36885@nixpkgs.nixlore.dev> <36885.rc173975804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36885#discussion_r173976695
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/robo3t/default.nix b/pkgs/applications/misc/robo3t/default.nix
> @@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
>    meta = {
>      homepage = https://robomongo.org/;
>      description = "Query GUI for mongodb";
> -    platforms = stdenv.lib.intersectLists stdenv.lib.platforms.linux stdenv.lib.platforms.x86_64;
> +    platforms = [ "x86_64-linux" ];

That is the only intersection, no?
