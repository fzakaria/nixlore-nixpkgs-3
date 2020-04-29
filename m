From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: add gtk3 and glib setup hooks
Date: Wed, 29 Apr 2020 04:16:13 +0000
Message-ID: <86281.rc417057676@nixpkgs.nixlore.dev>
In-Reply-To: <86281.patch.c20c1f270528@nixpkgs.nixlore.dev>
References: <86281@nixpkgs.nixlore.dev> <86281.patch.c20c1f270528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86281#discussion_r417057676
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -40,7 +40,7 @@ in buildPythonApplication rec {
>      sha256 = "1g093g0difnkjmnm91p20issdsxn9ri4c56zzddj5wfrbmhwdfag";
>    };
>  
> -  nativeBuildInputs = [ wrapGAppsHook ];
> +  nativeBuildInputs = [ wrapGAppsHook gtk3 glib ];

put these in `buildInputs`, these are runtime dependencies.
See also https://nixos.org/nixpkgs/manual/#sec-language-gnome
