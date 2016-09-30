From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.13 -> 1.5.14
Date: Fri, 30 Sep 2016 12:37:21 +0000
Message-ID: <19094.rc81330424@nixpkgs.nixlore.dev>
In-Reply-To: <19094.rc81330126@nixpkgs.nixlore.dev>
References: <19094@nixpkgs.nixlore.dev> <19094.rc81330126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19094#discussion_r81330424
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -29,12 +30,14 @@ stdenv.mkDerivation rec {
>      "--disable-memconf"
>      "--enable-ui"
>      "--enable-python-library"
> +    "--with-emoji-json-file=${nodePackages.emojione}/lib/node_modules/emojione/emoji.json"

IIUC, it is a build-time dependency only. We should check it's not retained at run-time.
