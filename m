From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: update
Date: Fri, 11 Nov 2016 13:20:11 +0000
Message-ID: <20320.rc87586606@nixpkgs.nixlore.dev>
In-Reply-To: <20320.rc87523807@nixpkgs.nixlore.dev>
References: <20320@nixpkgs.nixlore.dev> <20320.rc87523807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20320#discussion_r87586606
X-GitHub-Login: Profpatsch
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

Nah, it’s the emacs syntax recognition that is buggy here. To be fair, it’s not trivial to parse nix’s arbitrarily nested splices. And in Emacs syntax hilighting is mostly done with regexes afaik.
