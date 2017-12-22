From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakatime: Explicit `checkPhase`
Date: Fri, 22 Dec 2017 09:08:10 +0000
Message-ID: <32935.rc158452788@nixpkgs.nixlore.dev>
In-Reply-To: <32935.rc158338726@nixpkgs.nixlore.dev>
References: <32935@nixpkgs.nixlore.dev> <32935.rc158338726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32935#discussion_r158452788
X-GitHub-Login: markus1189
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

Does it default to `${pname}-${version}`?
