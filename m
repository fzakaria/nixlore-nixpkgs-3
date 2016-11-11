From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: update
Date: Fri, 11 Nov 2016 01:38:57 +0000
Message-ID: <20320.rc87523807@nixpkgs.nixlore.dev>
In-Reply-To: <20320.patch.d48846756f3e@nixpkgs.nixlore.dev>
References: <20320@nixpkgs.nixlore.dev> <20320.patch.d48846756f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20320#discussion_r87523807
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/update.nix b/pkgs/applications/networking/browsers/chromium/update.nix
> @@ -64,7 +64,7 @@ in rec {
>      csv2nix = name: src: import (runCommand "${name}.nix" {
>        src = builtins.fetchurl src;
>      } ''
> -      esc() { echo "\"$(echo "$1" | sed -e 's/"\\$/\\&/')\""; }
> +      esc() { echo "\"$(echo "$1" | sed -e 's/"\\$/\\&/')\""; } # ohai emacs "

Could the Nix syntax be fixed upstream? Just wondering because I have seen these comments in various places now...
