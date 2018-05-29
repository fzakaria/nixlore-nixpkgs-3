From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkd: dontStrip as a workaround for binutils strip problem
Date: Tue, 29 May 2018 22:48:29 +0000
Message-ID: <41226.rc191597770@nixpkgs.nixlore.dev>
In-Reply-To: <41226.patch.9aa1e66bd32f@nixpkgs.nixlore.dev>
References: <41226@nixpkgs.nixlore.dev> <41226.patch.9aa1e66bd32f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41226#discussion_r191597770
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkd/default.nix b/pkgs/development/libraries/gtkd/default.nix
> @@ -84,6 +84,9 @@ stdenv.mkDerivation rec {
>  
>    installFlags = "prefix=$(out)";
>  
> +  # Workaround for https://github.com/NixOS/nixpkgs/issues/40397

Can you add a comment here that this should be removed after upgrading binutils to 2.31?
