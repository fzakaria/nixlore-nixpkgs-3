From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.2.2 -> 1.3.0
Date: Sat, 21 Dec 2019 03:04:20 +0000
Message-ID: <76112.rc360625378@nixpkgs.nixlore.dev>
In-Reply-To: <76112.rc360620180@nixpkgs.nixlore.dev>
References: <76112@nixpkgs.nixlore.dev> <76112.rc360620180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76112#discussion_r360625378
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -99,6 +93,7 @@ stdenv.mkDerivation rec {
>      # Force using nixpkgs dependencies
>      sed -i '/MODULES += contrib/d' make/include/main.defs
>      sed -i '/PKG_CONFIG_PATH=/d' gtk/module.rules
> +    sed -i 's/^[[:space:]]*\(meson\|ninja\)[[:space:]]*= ToolProbe.*$//g' make/configure.py

Removing nasm followed the same pattern. cmake involved a larger edit that I'm not sure will be as well received. Let me know.
