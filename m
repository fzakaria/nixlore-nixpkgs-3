From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromium: replace update.nix with Python impl
Date: Wed, 06 Nov 2019 21:11:28 +0000
Message-ID: <72932.rc343329368@nixpkgs.nixlore.dev>
In-Reply-To: <72932.patch.de69b705d2af@nixpkgs.nixlore.dev>
References: <72932@nixpkgs.nixlore.dev> <72932.patch.de69b705d2af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72932#discussion_r343329368
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -31,10 +31,11 @@ in let
>    chromium = {
>      inherit stdenv llvmPackages;
>  
> -    upstream-info = (callPackage ./update.nix {}).getChannel channel;
> +    upstream-info = with builtins;
> +      (fromJSON (readFile ./upstream-info.json)).${channel};

`lib.importJSON` again.
