From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-wrapper: remove dead npapi plugin code
Date: Thu, 16 Apr 2020 08:10:15 +0000
Message-ID: <85307.rc409363608@nixpkgs.nixlore.dev>
In-Reply-To: <85307.rc409306526@nixpkgs.nixlore.dev>
References: <85307@nixpkgs.nixlore.dev> <85307.rc409306526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85307#discussion_r409363608
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -38,32 +35,25 @@ let
> [...]
> +            "enableGoogleTalkPlugin"
> +            "enableFriBIDPlugin"
> +            "enableGnomeExtensions"
> +            "enableBluejeans"
> +            "enableAdobeReader"
> +          ];
> +        in if removed != []
> +           then throw "Your configuration mentions ${lib.concatMapStringsSep ", " (p: browserName + "." + p) removed}. All plugin related options have been removed since Firefox no longer supports npapi plugins"

Will add a link
