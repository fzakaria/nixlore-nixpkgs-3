From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: reuse individual fonts
Date: Sat, 02 May 2020 09:07:53 +0000
Message-ID: <86459.rc418934407@nixpkgs.nixlore.dev>
In-Reply-To: <86459.patch.5c158af459f8@nixpkgs.nixlore.dev>
References: <86459@nixpkgs.nixlore.dev> <86459.patch.5c158af459f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86459#discussion_r418934407
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts/default.nix b/pkgs/data/fonts/nerdfonts/default.nix
> @@ -25,33 +26,97 @@ let
> [...]
> +    "ShareTechMono" = "share-tech-mono";
> +    "SourceCodePro" = "source-code-pro";
> +    "SpaceMono" = "space-mono";
> +    "Terminus" = "terminus";
> +    "Tinos" = "tinos";
> +    "Ubuntu" = "ubuntu";
> +    "UbuntuMono" = "ubuntu-mono";
> +    "VictorMono" = "victor-mono";

I don't like this at all, sorry. Part of the point of https://github.com/NixOS/nixpkgs/pull/84858 was to also automate the process of fetching the available fonts there. This is a hand made dictionary I see no way of automating.
