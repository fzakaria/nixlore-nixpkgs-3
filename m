From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slock: adds ability to add custom patches
Date: Fri, 08 Sep 2017 14:50:52 +0000
Message-ID: <29108.rc137810115@nixpkgs.nixlore.dev>
In-Reply-To: <29108.patch.67120e231d86@nixpkgs.nixlore.dev>
References: <29108@nixpkgs.nixlore.dev> <29108.patch.67120e231d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29108#discussion_r137810115
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/slock/default.nix b/pkgs/misc/screensavers/slock/default.nix
> @@ -17,7 +18,9 @@ stdenv.mkDerivation rec {
>  
>    installFlags = "DESTDIR=\${out} PREFIX=";
>  
> -  patchPhase = "sed -i '/chmod u+s/d' Makefile";
> +  inherit patches;
> +
> +  postPatch = "sed -i '/chmod u+s/d' Makefile";

The `postPatch` looks good to me though. So I would only remove `inherit patches;`.
