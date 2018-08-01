From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Upstream sessions
Date: Wed, 01 Aug 2018 13:21:11 +0000
Message-ID: <43992.rc206875212@nixpkgs.nixlore.dev>
In-Reply-To: <43992.rc206872898@nixpkgs.nixlore.dev>
References: <43992@nixpkgs.nixlore.dev> <43992.rc206872898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992#discussion_r206875212
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
> @@ -91,9 +99,15 @@ in
>          example = "none";
>          description = "Default desktop manager loaded if none have been chosen.";
>          apply = defaultDM:
> +          let
> +            extraNames = concatMap (extraPackage: concatMap (d: builtins.match "(.*).desktop" d)
> +              (builtins.attrNames (builtins.readDir "${extraPackage}/share/xsessions")))

Ah, yes I was wondering if it would actually work when I wrote it. Might be cleanest to just switch the `throw` to a `trace` warning that the default might not exist?
