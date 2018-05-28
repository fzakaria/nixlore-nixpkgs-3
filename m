From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix derivation names
Date: Mon, 28 May 2018 12:57:23 +0000
Message-ID: <41162.rc191200140@nixpkgs.nixlore.dev>
In-Reply-To: <41162.rc191122098@nixpkgs.nixlore.dev>
References: <41162@nixpkgs.nixlore.dev> <41162.rc191122098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41162#discussion_r191200140
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
> @@ -14,18 +14,17 @@ with stdenv.lib;
> [...]
>    optionOnOff = option: "${if option then "on" else "off"}";
> -  urlVersion = replaceStrings ["."] ["_"];
>  in
>  
>  stdenv.mkDerivation rec {
>    name = "simgrid-${version}";
> -  version = "3.17";
> +  version = "3.19.1";

Yes, sorry for not mentioning that in the PR text it used to be more clear before I fixed the merge conflicts with master. I'll move this into it's own PR.
