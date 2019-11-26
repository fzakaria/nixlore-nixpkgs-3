From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pango, pygtk: fixing up newer pango and pygtk
Date: Tue, 26 Nov 2019 20:20:26 +0000
Message-ID: <74282.rc350961643@nixpkgs.nixlore.dev>
In-Reply-To: <74282@nixpkgs.nixlore.dev>
References: <74282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74282#discussion_r350961643
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/1.43.nix b/pkgs/development/libraries/pango/1.43.nix
> @@ -0,0 +1,88 @@
> [...]
> +  FONTCONFIG_FILE = makeFontsConf {
> +    fontDirectories = [ freefont_ttf ];
> +  };
> +
> +  doCheck = false; # /layout/valid-1.markup: FAIL
> +
> +  passthru = {
> +    updateScript = gnome3.updateScript {

Let's not have the update script here as every time we run updates I'd have to discard the diff that updates this to a later version.
