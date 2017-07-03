From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: Fix cyclic dependency on darwin
Date: Mon, 03 Jul 2017 21:34:33 +0000
Message-ID: <27104.rc125359677@nixpkgs.nixlore.dev>
In-Reply-To: <27104.patch.7f7b74dfed2e@nixpkgs.nixlore.dev>
References: <27104@nixpkgs.nixlore.dev> <27104.patch.7f7b74dfed2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27104#discussion_r125359677
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gogs/default.nix b/pkgs/applications/version-management/gogs/default.nix
> @@ -26,7 +26,9 @@ buildGoPackage rec {
>  
>    outputs = [ "bin" "out" "data" ];
>  
> -  postInstall = ''
> +  postInstall = stdenv.lib.optionalString (stdenv.isDarwin) ''

parenthesis are not needed
