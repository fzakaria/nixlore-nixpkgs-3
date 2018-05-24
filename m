From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Thu, 24 May 2018 08:05:19 +0000
Message-ID: <41009.rc190496970@nixpkgs.nixlore.dev>
In-Reply-To: <41009.patch.02297beade78@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev> <41009.patch.02297beade78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#discussion_r190496970
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -51,7 +51,7 @@ let
>  
>    in
>    stdenv.mkDerivation {
> -      inherit name;
> +      name = "${name}-${stdenv.lib.getVersion neovim}";

This seems to cause name clash between unwrapped and wrapped version.
