From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surf: add run-time dependencies to PATH
Date: Sun, 13 Oct 2019 06:44:42 +0000
Message-ID: <70502.rc334265103@nixpkgs.nixlore.dev>
In-Reply-To: <70502.rc331795403@nixpkgs.nixlore.dev>
References: <70502@nixpkgs.nixlore.dev> <70502.rc331795403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70502#discussion_r334265103
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/surf/default.nix b/pkgs/applications/networking/browsers/surf/default.nix
> @@ -13,13 +14,21 @@ stdenv.mkDerivation rec {
> [...]
>  
>    inherit patches;
>  
>    installFlags = [ "PREFIX=$(out)" ];
>  
> +  # Add run-time dependencies to PATH. Append them to PATH so the user can
> +  # override the dependencies with their own PATH.
> +  postInstall = let

Thanks! I made some changes, do they look right now?
