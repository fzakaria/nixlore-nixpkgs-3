From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.2.2 -> 1.3.0
Date: Fri, 20 Dec 2019 23:47:55 +0000
Message-ID: <76112.rc360610014@nixpkgs.nixlore.dev>
In-Reply-To: <76112.patch.7978601e8dfe@nixpkgs.nixlore.dev>
References: <76112@nixpkgs.nixlore.dev> <76112.patch.7978601e8dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76112#discussion_r360610014
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -118,6 +116,12 @@ stdenv.mkDerivation rec {
>      cd build
>    '';
>  
> +  dontUseNinjaBuild = true;

I think it would be even better if we did not need these. IMHO it is Handbrake build system bug that the build tools are required even if we are using the libraries from system. Maybe open issue about this too.
