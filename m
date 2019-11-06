From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromium: replace update.nix with Python impl
Date: Wed, 06 Nov 2019 21:10:41 +0000
Message-ID: <72932.rc343329009@nixpkgs.nixlore.dev>
In-Reply-To: <72932.patch.de69b705d2af@nixpkgs.nixlore.dev>
References: <72932@nixpkgs.nixlore.dev> <72932.patch.de69b705d2af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72932#discussion_r343329009
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -99,18 +100,22 @@ let
>    versionRange = min-version: upto-version:
>      let inherit (upstream-info) version;
>          result = versionAtLeast version min-version && versionOlder version upto-version;
> -        stable-version = (import ./upstream-info.nix).stable.version;
> +        stable-version = with builtins;
> +          (fromJSON (readFile ./upstream-info.json)).stable.version;

I'd suggest using [`lib.importJSON`](https://github.com/NixOS/nixpkgs/blob/dec234f986dec6a6011ca5dc11ed6bd07298d867/lib/trivial.nix#L277-L282) here.
