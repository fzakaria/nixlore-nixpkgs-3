From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakatime: Explicit `checkPhase`
Date: Thu, 21 Dec 2017 17:51:28 +0000
Message-ID: <32935.rc158338726@nixpkgs.nixlore.dev>
In-Reply-To: <32935.patch.4be731124287@nixpkgs.nixlore.dev>
References: <32935@nixpkgs.nixlore.dev> <32935.patch.4be731124287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32935#discussion_r158338726
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wakatime/default.nix b/pkgs/tools/misc/wakatime/default.nix
> @@ -1,7 +1,8 @@
>  { stdenv, buildPythonApplication, fetchFromGitHub }:
>  
>  buildPythonApplication rec {
> -  name = "wakatime-${version}";
> +  baseName = "wakatime";
> +  name = "${baseName}-${version}";

name can be dropped
