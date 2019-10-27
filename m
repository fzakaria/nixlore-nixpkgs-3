From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace make/build/configure/patchFlags with nix lists
Date: Sun, 27 Oct 2019 13:27:29 +0000
Message-ID: <72085.rc339342781@nixpkgs.nixlore.dev>
In-Reply-To: <72085.patch.53bfd5366132@nixpkgs.nixlore.dev>
References: <72085@nixpkgs.nixlore.dev> <72085.patch.53bfd5366132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72085#discussion_r339342781
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aeolus/default.nix b/pkgs/applications/audio/aeolus/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>  
>    preBuild = "cd source";
>  
> -  makeFlags = "DESTDIR= PREFIX=$(out)";
> +  makeFlags = [ "DESTDIR=" "PREFIX=$(out)" ];

Should we use placeholder?
